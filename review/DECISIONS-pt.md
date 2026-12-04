# Revisão para a primeira publicação do RHIM

Pacote preparado para https://github.com/GeTeA-IFSC/RHIM. Manter privado durante a revisão.

## Decisões necessárias

1. Qual combinação de revisão de cada placa e firmware reproduz os resultados da tese? Não escolher apenas pelo maior número no nome.
2. Quais versões devem ser distribuição principal e quais devem ficar no histórico?
3. Confirmar a relação entre os arquivos `-a5`, os projetos principais, BOMs, PDFs e CADCAM.
4. Identificar dependências, versões e licença original da biblioteca AD5933 e de X9C10X.
5. Confirmar autores e direitos dos materiais; selecionar licenças de hardware, firmware e documentação.
6. Completar montagem, alimentação, jumpers, calibração, protocolo e exemplos de saída.
7. Compilar as versões selecionadas e registrar ensaios de bancada e compatibilidade.

## Tratamento dos arquivos

As cópias incluídas preservam os bytes dos originais. Backups e arquivos locais do CAD foram separados da distribuição; nenhuma exclusão foi feita no ZIP original. Compras, referências, datasheets, coleções antigas, a pasta `_outros` e o ZIP de Tomoboard na raiz foram adiados para revisão separada. Não foram classificados como desnecessários ou duplicados sem inspeção. Arquivos compactados incluídos continuam compactados e requerem revisão interna.

O inventário registra todos os caminhos do ZIP e a decisão tomada para cada arquivo, com hash SHA-256.

## Como usar este pacote

Descompactar primeiro e revisar esta lista. O conteúdo da pasta RHIM-review é destinado à raiz do repositório. Não enviar o ZIP como se fosse o código navegável do projeto. Usar Git/GitHub Desktop para a importação após a revisão das versões e das licenças. O README inicial já criado no GitHub precisa ser conciliado com este README, sem apagar inadvertidamente alterações feitas por vocês.
