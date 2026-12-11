# C#: breakpoints não funcionam

**Status:** aberto, nada implementado ainda. Este arquivo só registra o problema e as ideias de apoio.

## Sintoma

No VS Code, a configuração `Debug C# tests` (`.vscode/launch.json`) não permite criar/atingir breakpoints
em `DoublyLinkedList.cs` e `DoublyLinkedListTests.cs`.

## Como está hoje

- Launch `coreclr` apontando para `bin/Debug/net10.0/LinkedList.dll`, com `preLaunchTask: csharp: build tests`.
- `LinkedList.csproj`: `OutputType=Exe`, `net10.0`, `xunit.v3` 4.0.3 (Microsoft Testing Platform).
- Extensão recomendada: `ms-dotnettools.csharp`.

## Hipóteses a verificar (não confirmadas)

1. **Debugger indisponível no editor**: o `vsdbg` (debugger `coreclr`) só é licenciado para o VS Code da Microsoft.
   Em forks (Cursor, VSCodium etc.) ele não carrega e os breakpoints ficam cinza.
2. **Símbolos/build**: confirmar que o build é `Debug` e que existe `bin/Debug/net10.0/LinkedList.pdb`.
3. **DLL errada**: o `program` roda `LinkedList.dll` direto; com xunit.v3 o certo pode ser o host gerado (`LinkedList`)
   ou `dotnet test`, e o processo pode terminar antes do debugger anexar.
4. **Suporte a net10.0** na versão instalada da extensão C# / do SDK.
5. **`justMyCode: true`** escondendo frames — improvável de impedir o breakpoint, mas vale testar `false`.

## Auxílios possíveis (a escolher, se for implementar)

- Alternativa ao `vsdbg`: `netcoredbg` (Samsung) via extensão compatível.
- Trocar o launch para `"program": "dotnet"` com `args: ["test"]` e `env: { "VSTEST_HOST_DEBUG": "1" }`,
  ou anexar com `request: "attach"` (`processId` via `${command:pickProcess}`).
- Pausar via código, temporariamente: `System.Diagnostics.Debugger.Launch()` / `Debugger.Break()` no teste.
- Fallback sem debugger: `Console.WriteLine` / `ITestOutputHelper` nos testes.
- Task `csharp: build tests` com `-c Debug` explícito.

## Checklist para investigar

- [ ] Qual editor está sendo usado (VS Code oficial ou fork)?
- [ ] `dotnet --version` e versão da extensão C#.
- [ ] O Output → "C#" / "Debug Console" mostra erro ao iniciar o `coreclr`?
- [ ] O `.pdb` existe e é atual?
