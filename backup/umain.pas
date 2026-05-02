unit uMain;

{$mode objfpc}{$H+}

interface

uses
    Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls,
    SQLite3Conn, SQLDB;

type

    { TfrmMain }

    TfrmMain = class(TForm)
        btnConectar: TButton;
        lblStatus: TLabel;
        procedure btnConectarClick(Sender: TObject);
    private
        FConn: TSQLite3Connection;
        FTrans: TSQLTransaction;
    public
    end;

var
    frmMain: TfrmMain;

implementation

{$R *.lfm}

procedure TfrmMain.btnConectarClick(Sender: TObject);
begin
    FConn := TSQLite3Connection.Create(nil);
    FTrans := TSQLTransaction.Create(nil);
      try
        FConn.Transaction := FTrans;
        FTrans.DataBase := FConn;
        FConn.DatabaseName := ExtractFilePath(Application.ExeName) + 'testedb.db';

        FConn.Open;

        if FConn.Connected then
            lblStatus.Caption := 'Conexão OK! Banco criado em: ' + FConn.DatabaseName
        else
            lblStatus.Caption := 'Falha na conexão.';

      except
        on E: Exception do
          begin
            lblStatus.Caption := 'Erro: ' + E.Message;
            FConn.Free;
            FTrans.Free;
          end;
      end;
end;

end.
