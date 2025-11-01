import * as React from "react";
import mermaid from "mermaid";

interface MermaidProps {
  code: string;
}

export default function MermaidWidget(props: MermaidProps) {
  const ref = React.useRef<HTMLDivElement>(null);

  React.useEffect(() => {
    if (!ref.current) return;

    mermaid.initialize({ startOnLoad: false });
    const renderGraph = async () => {
      try {
        const { svg } = await mermaid.render(
          "mermaid-" + Math.random().toString(36).slice(2),
          props.code
        );
        ref.current!.innerHTML = svg;
      } catch (err) {
        ref.current!.innerText = "Mermaid rendering error: " + String(err);
      }
    };

    renderGraph();
  }, [props.code]);

  return <div ref={ref} />;
}
