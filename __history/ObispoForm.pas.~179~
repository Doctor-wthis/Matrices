unit ObispoForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids, Vcl.Menus, ObispoMatrix,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    GridCarga: TStringGrid;
    Hscroll: TScrollBar;
    Vscroll: TScrollBar;
    MainMenu1: TMainMenu;
    Procedimientos1: TMenuItem;
    Funciones1: TMenuItem;
    GridDescarga: TStringGrid;
    Cargar1: TMenuItem;
    Descargar1: TMenuItem;
    Operaciones1: TMenuItem;
    Suma1: TMenuItem;
    Resta1: TMenuItem;
    Producto1: TMenuItem;
    setX0: TMenuItem;
    setX1: TMenuItem;
    getX0: TMenuItem;
    getX1: TMenuItem;
    addRow1: TMenuItem;
    addCol1: TMenuItem;
    setMatrix1: TMenuItem;
    getMatrix1: TMenuItem;
    setDimension1: TMenuItem;
    isSymetric1: TMenuItem;
    Label1: TLabel;
    cargarNulo1: TMenuItem;
    CargarTrianguloInferior1: TMenuItem;
    CargarTriangulo1: TMenuItem;
    Image1: TImage;
    sumaDiagonales1: TMenuItem;
    sumalaterales1: TMenuItem;
    sumafilas: TMenuItem;
    sumaColumnas: TMenuItem;
    MetodosNumericos: TMenuItem;
    eliminacionGauss1: TMenuItem;
    procedure HscrollChange(Sender: TObject);
    procedure VscrollChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Suma1Click(Sender: TObject);
    procedure setX0Click(Sender: TObject);
    procedure setX1Click(Sender: TObject);
    procedure getX0Click(Sender: TObject);
    procedure getX1Click(Sender: TObject);
    procedure addRow1Click(Sender: TObject);
    procedure setMatrix1Click(Sender: TObject);
    procedure getMatrix1Click(Sender: TObject);
    procedure setDimension1Click(Sender: TObject);
    procedure addCol1Click(Sender: TObject);
    procedure isSymetric1Click(Sender: TObject);
    procedure cargarNulo1Click(Sender: TObject);
    procedure CargarTrianguloInferior1Click(Sender: TObject);
    procedure CargarTriangulo1Click(Sender: TObject);
    procedure sumaDiagonales1Click(Sender: TObject);
    procedure sumalaterales1Click(Sender: TObject);
  private
    X, X0, X1: Matrix;
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

{Constructor}
procedure TForm1.FormCreate(Sender: TObject);
begin
  X:= Matrix.Create;
  X0:= Matrix.Create;
  X1:= Matrix.Create;
end;

{Procedimientos}
procedure TForm1.setDimension1Click(Sender: TObject);
Var
  i, j: String;
begin
  i:= InputBox('Número de Filas', 'Introduzca el número de Filas: ', '');
  j:= InputBox('Número de Columnas', 'Introduzca el número de columnas: ','');
  X.setDimension(StrToInt(i), StrToInt(j));
  GridCarga.RowCount:= X.getRows;
  GridCarga.ColCount:= X.getCols;
end;

procedure TForm1.setMatrix1Click(Sender: TObject);
Var
  i, j: Word;
begin
  i:= 0;
  j:= 0;
  while i < X.getRows do
  begin
    while j < X.getCols do
    begin
      X.modifElement(i, j, StrToInt(GridCarga.Cells[j, i]));
      Inc(j);
    end;
    j:= 0;
    Inc(i);
  end;
end;

procedure TForm1.getMatrix1Click(Sender: TObject);
Var
  i, j: Word;
begin
  i:= 0;
  j:= 0;
  GridDescarga.RowCount:= X.getRows;
  GridDescarga.ColCount:= X.getCols;
  while i < GridDescarga.RowCount do
  begin
    while j < GridDescarga.ColCount do
    begin
      GridDescarga.Cells[j, i]:= FloatToStr(X.getElement(i, j));
      Inc(j);
    end;
    j:= 0;
    Inc(i);
  end;
end;

procedure TForm1.addRow1Click(Sender: TObject);
begin
  X.addRow;
  GridCarga.RowCount:= X.getRows;
end;

procedure TForm1.cargarNulo1Click(Sender: TObject);
begin
  X.setNulo;
end;

procedure TForm1.CargarTriangulo1Click(Sender: TObject);
begin
  X.setTriangle;
end;

procedure TForm1.CargarTrianguloInferior1Click(Sender: TObject);
begin
  X.setDiagonalInv;
end;

procedure TForm1.addCol1Click(Sender: TObject);
begin
  X.addCol;
  GridCarga.ColCount:= X.getCols;
end;

{Funciones}

{Formulario}
procedure TForm1.HscrollChange(Sender: TObject);
begin
  GridCarga.ColCount:= HScroll.Position;
end;

procedure TForm1.isSymetric1Click(Sender: TObject);
begin
  if X.isSymetric then
    Label1.Caption:= 'True'
  else
    Label1.Caption:= 'False'
end;

procedure TForm1.VscrollChange(Sender: TObject);
begin
  GridCarga.RowCount:= Vscroll.Position;
end;

{OPS}

procedure TForm1.setX0Click(Sender: TObject);
begin
  X0.setDimension(GridCarga.RowCount, GridCarga.ColCount);
  X0.setMatrix(GridCarga);
end;

procedure TForm1.setX1Click(Sender: TObject);
begin
  X1.setDimension(GridCarga.RowCount, GridCarga.ColCount);
  X1.setMatrix(GridCarga);
end;

procedure TForm1.getX0Click(Sender: TObject);
begin
  X0.getMatrix(GridDescarga);
end;

procedure TForm1.getX1Click(Sender: TObject);
begin
  X1.getMatrix(GridDescarga);
end;

procedure TForm1.Suma1Click(Sender: TObject);
begin
  X0.Suma(X1, GridDescarga);
end;

procedure TForm1.sumaDiagonales1Click(Sender: TObject);
begin
  Label1.Caption:=FloatToStr(X.diagonalsSum);
end;

procedure TForm1.sumalaterales1Click(Sender: TObject);
begin
  Label1.Caption:=FloatToStr(X.lateralSum);
end;

end.
