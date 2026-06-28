#pragma once
#include "chessgame.h"
#include <QVector>

class AI {
public:
    AI(PieceColor color);

    Move getBestMove(ChessGame& game);

    void setDepth(int d) { depth_ = d; }
    int getDepth() const { return depth_; }

private:
    PieceColor aiColor_;
    int depth_;

    int evaluate(const ChessBoard& board) const;
    int minimax(ChessGame& game, int depth, int alpha, int beta, bool maximizing);
    void sortMoves(QVector<Move>& moves, const ChessBoard& board) const;
    int getPositionValue(PieceType type, int row, int col, PieceColor color) const;
};
