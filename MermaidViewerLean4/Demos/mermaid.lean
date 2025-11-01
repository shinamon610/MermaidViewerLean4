import ProofWidgets.Component.HtmlDisplay

open Lean ProofWidgets
open scoped ProofWidgets.Jsx

structure MermaidProps where
  code : String := ""        -- mermaid 記述
  deriving ToJson, FromJson, Inhabited

@[widget_module]
def Mermaid : Component MermaidProps where
  -- mermaid 本体をバンドルした JS を読み込む
  javascript := include_str ".." / ".." / ".lake" / "build" / "js" / "mermaidDisplay.js"

def theme:String := "
%%{
  init: {
    'theme': 'base',
    'themeVariables': {
        'fontFamily': 'arial',
        'fontSize': '24px',
        'primaryColor': '#0af',
        'primaryBorderColor': '#00f',
        'primaryTextColor': '#000',
        'lineColor': '#fff'
    }
  }
}%%

%% fontFamily           フォント
%% fontSize             フォントサイズ
%% primaryColor         ノード 塗り潰し色
%% primaryBorderColor   ノード 枠線色
%% primaryTextColor     ノード 文字色
%% lineColor            線色
"

-- サンプル：フローチャートを描画
def exampleGraph : String :=
  "graph TD\n" ++
  "    A[Start] --> B{Is it OK?}\n" ++
  "    B -- Yes --> C[Finish]\n" ++
  "    B -- No  --> D[Fix it]\n" ++
  "    D --> B"++"
  subgraph T
    AA
  end
  "

#html <Mermaid code={theme++exampleGraph} />
