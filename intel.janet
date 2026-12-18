# Pure-Janet JetBrains-style language intelligence for java.

(def- java-keywords ["abstract" "assert" "boolean" "break" "byte" "case" "catch" "char" "class" "continue" "default" "do" "double" "else" "enum" "extends" "false" "final" "finally" "float" "for" "if" "implements" "import" "instanceof" "int" "interface" "long" "native" "new" "null" "package" "private" "protected" "public" "record" "return" "sealed" "short" "static" "super" "switch" "synchronized" "this" "throw" "throws" "transient" "true" "try" "var" "void" "volatile" "while" "yield"])
(def- java-stdlib ["System.out.println" "String" "List" "Map" "Set" "Optional" "Stream" "Objects.requireNonNull" "CompletableFuture"])
(def- java-symbol-rules [["public class " "class"] ["class " "class"] ["public interface " "interface"] ["interface " "interface"] ["public record " "struct"] ["enum " "enum"] ["package " "module"]])
(def- java-import-prefixes ["import "])

(lang-intel/define "java"
  {:keywords java-keywords
    :completions (janet-intel/context-completions "java" java-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "java" buf path text java-symbol-rules java-import-prefixes))
    :hover (janet-intel/hover-with-ast "java")
    :inspections [(janet-intel/todo-inspection "java")
                  (janet-intel/trailing-ws-inspection "java")]
    :intentions [(janet-intel/flip-eq-intention "java")
                 (janet-intel/doc-comment-intention "java" "//")]})
