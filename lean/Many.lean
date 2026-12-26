import Replay
namespace Gray

def many1 : List Claim := [
  (0,0,[])]
def many911 : List Claim := [
  (0,1,[[([false],0,0),([true],0,0)]])]
def many32621 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (1,3,[[([true,false],0,0),([false],0,1),([true,true],0,0)]]),
  (0,2,[[([false,false],0,0),([true],0,1),([false,true],0,0)]])]
def many313481 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (2,5,[[([false],1,0),([true],0,2)]]),
  (0,2,[[([false,false,false],0,0),([true],0,2),([false,false,true],0,0),([false,true],1,0)]])]
def many482902 : List Claim := [
  (0,3,[[([false],0,3),([true,true,true],0,1),([true,false,true],1,0),([true,false,false],0,1),([true,true,false],1,0)],[([false],0,3),([true],3,1)]]),
  (3,5,[[([true,true],0,1),([false],3,0),([true,false],0,1)],[([true,true],0,2),([false,true],2,1),([false,false],1,0),([true,false],0,1)]]),
  (0,6,[[([false,false],0,1),([true],2,5),([false,true],2,1)],[([false,false],0,1),([true,false],1,0),([true,true],0,2),([false,true],2,1)]]),
  (0,5,[[([false,false],0,1),([false,true],1,2),([true],5,2)],[([false],0,3),([true,true],1,0),([true,false],0,1)]])]
def many482057 : List Claim := [
  (1,2,[[([true],0,3),([false],3,1)]]),
  (1,4,[[([true,false,false],0,1),([true,false,true],1,2),([true,true],5,2),([false,true],2,0),([false,false],0,1)],[([true],0,5),([false,true],2,0),([false,false],0,1)],[([true],0,3),([false,true],1,0),([false,false],0,1)],[([true],0,5),([false],5,2)]])]
def many486527 : List Claim := [
  (0,2,[[([false,false],0,1),([true,false],1,3),([true,true],3,5),([false,true],5,0)],[([false,false],0,1),([true,false],1,0),([true,true],0,5),([false,true],5,0)],[([false,false],0,1),([true,false],1,0),([true,true],0,3),([false,true],3,0)],[([false,false,false],0,1),([false,false,true],1,0),([true,false],1,0),([true,true],0,3),([false,true],3,0)],[([false,false,false],0,1),([true],4,2),([false,false,true],0,1),([false,true],3,0)],[([false,false,false],0,1),([false,false,true],1,0),([true,false,true],0,1),([true,false,false],1,0),([true,true],0,3),([false,true],3,0)],[([false,false],0,1),([true,false,true],0,1),([true,false,false],1,0),([true,true],0,3),([false,true],3,0)]]),
  (0,4,[[([false,false,false],0,1),([true],4,1),([false,true],0,5),([false,false,true],2,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,false,true],0,2),([true,true],5,0),([false,true],0,5),([false,false,true],2,0)],[([false,false,false],0,1),([true],4,1),([false,true],0,3),([false,false,true],1,0)],[([false,false,false],0,1),([true,false],2,0),([true,true],0,5),([false,true],5,3),([false,false,true],1,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,false,true],0,2),([true,true],5,0),([false,true],0,3),([false,false,true],1,0)]]),
  (1,3,[[([true,false,false],0,1),([false],4,2),([true,false,true],0,1),([true,true],3,0)],[([true,false,false],0,1),([false],4,2),([true,false,true],0,2),([true,true],5,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,3),([true,true],3,0)],[([true,false,false],0,1),([false,false,false],1,0),([false,true],0,5),([false,false,true],2,0),([true,false,true],0,1),([true,true],3,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,5),([true,true],5,0)],[([true,false],0,1),([false,false],1,3),([false,true],3,5),([true,true],5,0)]]),
  (2,3,[[([false],1,2),([true],2,1)]])]
def many510083 : List Claim := [
  (0,1,[[([false],0,2),([true],2,0)]]),
  (0,4,[[([false,false,false],0,1),([false,true,false],1,0),([true],1,3),([false,true,true],0,6),([false,false,true],6,0)],[([false,false,false],0,1),([true,false],2,4),([true,true],4,2),([false,true,false],1,0),([false,true,true],0,6),([false,false,true],6,0)],[([false,false,false],0,1),([false,true,false],1,0),([true],1,3),([false,true,true],0,3),([false,false,true],3,0)],[([false,false,false],0,1),([false,true,false],1,0),([true,true,false],0,1),([true,false,false],1,0),([true,false,true],0,6),([true,true,true],6,0),([false,true,true],0,3),([false,false,true],3,0)]]),
  (0,2,[[([false,false,false],0,1),([true,false],2,1),([false,false,true],0,6),([false,true,true],6,0),([true,true],1,2),([false,true,false],1,0)],[([false,false,false],0,1),([true,false],2,1),([false,false,true],0,3),([false,true,true],3,0),([true,true],1,2),([false,true,false],1,0)]]),
  (3,4,[[([true],1,3),([false,true],1,2),([false,false],2,1)],[([true],1,3),([false,true],1,2),([false,false,false],1,3),([false,false,true],3,0)],[([true,true,false],0,1),([false,true,false],1,0),([false,false,false],0,1),([true,false,false],1,0),([true,false,true],0,3),([true,true,true],3,0),([false,true,true],0,3),([false,false,true],3,0)],[([true],1,3),([false],3,2)]]),
  (1,3,[[([true,false,false],0,1),([false,false,false],1,3),([false,false,true],3,5),([true,false,true],5,0),([true,true,true],0,6),([false,true,true],6,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false,false],0,1),([false,false],2,1),([true,false,true],0,5),([true,true,true],5,0),([false,true],1,2),([true,true,false],1,0)],[([true,false,false],0,1),([false,false],2,1),([true,false,true],0,5),([true,true,true],5,3),([false,true,true],3,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false,false],0,1),([false,false],2,1),([true,false,true],0,3),([true,true,true],3,0),([false,true],1,2),([true,true,false],1,0)],[([true,false,false],0,1),([false,false],2,1),([true,false,true],0,6),([true,true,true],6,0),([false,true],1,2),([true,true,false],1,0)],[([true,false,false],0,1),([false,false,false],1,0),([false,false,true],0,3),([true,false,true],3,5),([true,true,true],5,0),([false,true],1,2),([true,true,false],1,0)],[([true,false,false],0,1),([false,false,false],1,3),([false,false,true],3,0),([true,false,true],0,3),([true,true,true],3,0),([false,true],1,2),([true,true,false],1,0)],[([true,false,false],0,1),([false,false,false],1,0),([false,false,true],0,3),([true,false,true],3,0),([true,true,true],0,3),([false,true,true],3,0),([false,true,false],0,1),([true,true,false],1,0)]]),
  (1,5,[[([true,false,false],0,1),([false,false],2,1),([false,true],1,2),([true,true,false],1,3),([true,true,true],3,5),([true,false,true],5,0)],[([true,false,false],0,1),([true,true],2,1),([false,true],1,2),([false,false,false],1,3),([false,false,true],3,5),([true,false,true],5,0)],[([true,false,false],0,1),([true,true,false],1,0),([false],1,3),([true,true,true],0,5),([true,false,true],5,0)],[([true,false,false],0,1),([false,false],2,1),([false,true],1,2),([true,true,false],1,0),([true,true,true],0,5),([true,false,true],5,0)],[([true,false,false],0,1),([true,true,false],1,0),([false],1,3),([true,true,true],0,3),([true,false,true],3,0)],[([true,false,false],0,1),([true,true,false],1,0),([false],1,3),([true,true,true],0,6),([true,false,true],6,0)],[([true,false,false],0,1),([true,true],2,1),([false,true],1,2),([false,false,false],1,0),([false,false,true],0,3),([true,false,true],3,0)],[([true,false,false],0,1),([false,false],2,1),([false,true],1,2),([true,true,false],1,0),([true,true,true],0,3),([true,false,true],3,0)]])]
def many762919 : List Claim := [
  (1,3,[[([true,false],0,2),([false],4,5),([true,true],2,0)]]),
  (0,7,[[([false],0,4),([true],4,3)]]),
  (2,3,[[([false],1,5),([true],5,1)],[([false],1,3),([true],3,1)]])]
def many484167 : List Claim := [
  (1,2,[[([true,false],0,4),([false,false,false],2,0),([false,false,true],0,2),([false,true,true],2,4),([true,true,true],4,0),([true,true,false],0,2),([false,true,false],2,0)],[([true,false],0,4),([false,false,false],2,0),([false,false,true],0,4),([false,true,true],4,2),([true,true,true],2,0),([true,true,false],0,2),([false,true,false],2,0)],[([true],0,4),([false],4,1)]]),
  (2,4,[[([false,true],0,5),([true,true],5,1),([true,false],1,5),([false,false],5,1)],[([false,true],0,5),([true,true],5,1),([true,false],1,0),([false,false],0,1)],[([false,true],0,5),([true,true],5,2),([true,false],2,0),([false,false],0,1)],[([false,true],0,3),([true,true],3,1),([true,false],1,0),([false,false],0,1)],[([false,true,false],0,1),([false,true,true],1,2),([true,true],5,4),([true,false,false],2,1),([true,false,true],1,2),([false,false],5,1)],[([false,true],0,3),([true,true],3,4),([true,false,false],2,1),([true,false,true],1,2),([false,false],5,1)],[([false,true],0,5),([true,true],5,4),([true,false,false],2,1),([true,false,true],1,2),([false,false],5,1)],[([false,true],0,3),([true,true,true],1,0),([true,true,false],0,1),([true,false],2,0),([false,false],0,1)]])]
def many482027 : List Claim := [
  (0,3,[[([false],0,2),([true],2,1)],[([false],0,4),([true],4,1)],[([false,false,false],0,2),([true,false],4,1),([false,false,true],0,1),([false,true],3,1),([true,true],1,0)],[([false,false],0,1),([false,true],1,3),([true,true,true],1,0),([true,false],1,4),([true,true,false],2,0)]]),
  (3,5,[[([true,true,false],0,4),([true,true,true],4,0),([false,true],1,0),([false,false],0,2),([true,false],2,1)],[([true,true],0,1),([false,true],1,0),([false,false],0,2),([true,false],2,1)],[([true,true],0,7),([false,true],7,0),([false,false],0,2),([true,false],2,1)],[([true,true,false],0,4),([true,true,true],4,0),([false,true],1,3),([false,false],3,2),([true,false],2,1)],[([true,true,false],0,4),([true,true,true],4,6),([false,true,true],6,4),([false,true,false],4,0),([false,false],0,2),([true,false],2,1)],[([true,true,false],0,4),([true,false,false],4,3),([false,false,false],3,1),([false,false,true],1,0),([false,true],1,3),([true,true,true],1,5),([true,false,true],5,0)],[([true,true],0,1),([false],3,4),([true,false],2,1)],[([true,true],0,4),([false,true],4,0),([false,false],0,2),([true,false],2,1)],[([true,true],0,1),([false,true,true],0,1),([false,true,false],1,0),([false,false],0,2),([true,false],2,1)],[([true,true],0,1),([false,true],1,0),([false,false],0,4),([true,false],4,1)],[([true,true],0,1),([false,true],1,0),([false,false],0,7),([true,false],7,1)],[([true,true],0,4),([false,true],4,0),([false,false],0,7),([true,false],7,1)]]),
  (0,5,[[([false],0,1),([true],1,2)],[([false,false],0,1),([false,true],1,6),([true,true],6,4),([true,false],4,1)],[([false,false],0,7),([false,true],7,0),([true],1,2)],[([false,false],0,1),([false,true,true],0,2),([false,true,false],2,3),([true,true],6,2),([true,false],2,1)],[([false,false],0,1),([false,true],1,0),([true],1,2)],[([false,false,false],0,1),([false,true,false],1,0),([true,true],0,1),([false,true,true],0,1),([false,false,true],1,3),([true,false],7,1)],[([false,false,false],0,1),([true,false,false],1,3),([true,true],6,2),([false,true,false],1,5),([false,true,true],5,4),([false,false,true],4,3),([true,false,true],3,0)],[([false,false],0,1),([false,true],1,6),([true,true],6,2),([true,false],2,1)]])]
def many491057 : List Claim := [
  (0,1,[[([false],0,3),([true],3,0)]]),
  (1,5,[[([true,false,false],0,2),([true,true],4,2),([false,true],2,1),([false,false],1,3),([true,false,true],1,0)],[([true,false,false],0,1),([true,true],2,1),([false],3,6),([true,false,true],1,0)],[([true,false,false],0,2),([true,true],4,1),([false],3,6),([true,false,true],1,0)],[([true,false,false],0,1),([true,true],2,1),([false,true],1,2),([false,false],2,5),([true,false,true],2,0)],[([true,false,false],0,2),([true,true,false],2,1),([false],5,3),([true,true,true],0,1),([true,false,true],1,0)],[([true,false,false],0,2),([true,true,false],2,1),([false],5,3),([true,true,true],0,4),([true,false,true],4,0)],[([true,false,false],0,2),([true,true],4,1),([false,true],1,4),([false,false,false],2,0),([false,false,true],0,4),([true,false,true],4,0)],[([true,false,false],0,1),([true,true],2,1),([false,true],1,2),([false,false,false],1,0),([false,false,true],0,4),([true,false,true],4,0)],[([true,false,false],0,2),([true,true],4,1),([false,true,true],0,1),([false,true,false],1,4),([false,false,false],4,0),([false,false,true],0,4),([true,false,true],4,0)]]),
  (1,6,[[([true],0,5),([false],5,3)],[([true,false,false],0,1),([true,true],2,1),([true,false,true],0,1),([false],6,3)],[([true],0,5),([false,true,false],1,2),([false,false,false],2,0),([false,false,true],0,1),([false,true,true],1,0)],[([true,false,false],0,2),([true,true],4,1),([true,false,true],0,1),([false],6,3)]])]
def many619619 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (0,2,[[([false,false],0,3),([true,false],3,0),([true,true],0,5),([false,true],5,0)],[([false,false],0,3),([true,false],3,0),([true,true],0,3),([false,true],3,0)]])]
def many622458 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (1,3,[[([true,false,false],0,3),([false,false,false],3,0),([false,true],0,5),([false,false,true],2,5),([true,false,true],5,0),([true,true],1,0)],[([true,false],0,1),([false],2,3),([true,true],1,0)]]),
  (0,2,[[([false,false,false],0,3),([true,false,false],3,0),([true,true],0,1),([true,false,true],0,5),([false,false,true],5,2),([false,true],5,0)],[([false,false,false],0,3),([true,false,false],3,0),([true,true],0,1),([true,false,true],0,3),([false,false,true],3,2),([false,true],5,0)]])]
def many483082 : List Claim := [
  (0,3,[[([false],0,3),([true],3,1)]]),
  (3,5,[[([true,true],0,1),([false],3,0),([true,false],0,1)]]),
  (0,6,[[([false,false],0,1),([true,false],1,0),([true,true],0,2),([false,true],2,1)],[([false,false],0,1),([true,false],1,3),([true,true,true],1,0),([true,true,false],0,1),([false,true],2,1)],[([false,false,false],0,1),([false,true,false],1,0),([true,true],0,1),([true,false],1,3),([false,false,true],1,5),([false,true,true],5,0)],[([false,false,false],0,1),([false,true,false],1,0),([true,true],0,1),([true,false],1,3),([false,false,true],1,3),([false,true,true],3,0)]]),
  (0,5,[[([false],0,3),([true,true],1,0),([true,false],0,1)]])]
def many754433 : List Claim := [
  (0,1,[[([false],0,2),([true],2,0)]]),
  (0,7,[[([false],0,2),([true,false],1,2),([true,true],2,1)]]),
  (4,6,[[([false,false,true],0,2),([false,false,false],2,1),([true,false],2,1),([true,true],1,2),([false,true],2,1)],[([false,false],1,2),([true,false],2,1),([true,true],1,2),([false,true],2,1)]]),
  (3,4,[[([true],1,3),([false,true],1,2),([false,false],2,1)],[([true],1,3),([false],3,2)]]),
  (1,3,[[([true,false,false],0,1),([false,false],2,1),([true,false,true],0,5),([true,true,true],5,3),([false,true,true],3,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false,false],0,1),([false,false],2,1),([true,false,true],0,5),([true,true,true],5,0),([false,true],1,2),([true,true,false],1,0)],[([true,false,false],0,1),([false,false,false],1,2),([false,false,true],2,5),([true,false,true],5,0),([true,true,true],0,6),([false,true,true],6,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false,false],0,1),([false,false],2,1),([true,false,true],0,3),([true,true,true],3,0),([false,true],1,2),([true,true,false],1,0)]]),
  (1,5,[[([true,false,false],0,1),([false,false],2,1),([false,true],1,2),([true,true,false],1,3),([true,true,true],3,5),([true,false,true],5,0)],[([true,false,false],0,1),([false,false],2,1),([false,true],1,2),([true,true,false],1,0),([true,true,true],0,5),([true,false,true],5,0)],[([true,false,false],0,1),([true,true],2,1),([false,true],1,2),([false,false,false],1,2),([false,false,true],2,5),([true,false,true],5,0)],[([true,false,false],0,1),([true,true,false],1,0),([false],1,3),([true,true,true],0,5),([true,false,true],5,0)],[([true,false,false],0,1),([true,true,false],1,0),([false],1,3),([true,true,true],0,3),([true,false,true],3,0)]])]
def many481997 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (1,3,[[([true,false],0,1),([false,false],1,0),([false,true],0,1),([true,true],1,0)],[([true,false],0,1),([false],2,5),([true,true],2,0)],[([true,false],0,1),([false],2,3),([true,true],1,0)],[([true,false],0,7),([false,false],7,0),([false,true],0,1),([true,true],1,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,1),([true,true,true],0,4),([true,true,false],4,0)],[([true,false],0,7),([false,false],7,0),([false,true],0,1),([true,true,true],0,4),([true,true,false],4,0)],[([true,false],0,1),([false,false],1,3),([false,true,true],1,0),([false,true,false],0,1),([true,true],2,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,2),([true,true],2,0)]]),
  (0,2,[[([false,false],0,1),([true,false],1,0),([true,true],0,1),([false,true],1,0)],[([false,false],0,2),([true],4,3),([false,true],1,0)],[([false,false],0,1),([true],2,5),([false,true],2,0)],[([false,false,false],0,2),([false,false,true],2,0),([true,false],1,0),([true,true],0,1),([false,true],1,0)],[([false,false],0,7),([true,false],7,0),([true,true],0,1),([false,true],1,0)],[([false,false,false],0,1),([false,false,true],1,3),([true,false],7,0),([true,true],0,1),([false,true],1,0)],[([false,false],0,1),([true,false],1,0),([true,true,false],0,4),([true,true,true],4,0),([false,true],1,0)],[([false,false],0,7),([true,false],7,0),([true,true,false],0,4),([true,true,true],4,0),([false,true],1,0)]]),
  (2,5,[[([false],1,0),([true],0,2)],[([false],1,5),([true],5,2)],[([false],1,3),([true,true],1,0),([true,false],0,1)],[([false],1,3),([true,true],1,0),([true,false,false],0,4),([true,false,true],4,0)],[([false],1,0),([true,false,false],0,4),([true,true,false],4,3),([true,true,true],3,1),([true,false,true],1,0)],[([false],1,0),([true,false,false],0,1),([true,true],2,5),([true,false,true],2,0)]]),
  (3,4,[[([true],1,0),([false],0,2)],[([true],1,5),([false],5,2)],[([true],1,3),([false,true],1,0),([false,false],0,1)],[([true,true,false],0,2),([true,false,false],2,0),([true,false,true],0,2),([true,true,true],2,0),([false],3,2)],[([true],1,3),([false,true],1,0),([false,false,false],0,4),([false,false,true],4,0)],[([true],1,0),([false,false,false],0,4),([false,true,false],4,3),([false,true,true],3,1),([false,false,true],1,0)],[([true],1,0),([false,false,false],0,1),([false,true],2,5),([false,false,true],2,0)]]),
  (1,5,[[([true,false,false],0,1),([false,false],2,0),([false,true],0,1),([true,true],1,3),([true,false,true],1,0)],[([true,false,false],0,1),([true,true],2,0),([false,true],0,2),([false,false],2,5),([true,false,true],2,0)],[([true,false,false],0,1),([false,false],2,0),([false,true],0,2),([true,true],2,5),([true,false,true],2,0)],[([true,false,false],0,1),([false,false],2,0),([false,true],0,2),([true,true,false],1,0),([true,true,true],0,1),([true,false,true],1,0)],[([true,false,false],0,1),([true,true,false],1,0),([false],1,3),([true,true,true],0,1),([true,false,true],1,0)],[([true,false,false],0,1),([false],4,3),([true,true],1,3),([true,false,true],1,0)],[([true,false,false],0,2),([false,false],4,0),([false,true],0,1),([true,true],1,5),([true,false,true],2,0)],[([true,false,false],0,2),([true,true],4,0),([false,true],0,2),([false,false],2,5),([true,false,true],2,0)],[([true,false,false],0,2),([false,false],4,3),([false,true],3,1),([true,true],1,5),([true,false,true],2,0)],[([true,false,false],0,1),([true,true],2,0),([false,true],0,1),([false,false],1,3),([true,false,true],1,0)],[([true,false,false],0,1),([false],4,3),([true,true],1,5),([true,false,true],2,0)],[([true,false,false],0,1),([false,false],2,0),([false,true],0,1),([true,true],1,5),([true,false,true],2,0)],[([true,false,false],0,4),([false,false,false],4,0),([false,false,true],0,1),([false,true,true],1,0),([false,true,false],0,1),([true,true,false],1,0),([true,true,true],0,1),([true,false,true],1,0)],[([true,false,false],0,4),([true,true,false],4,3),([false,true,false],3,1),([false,false],2,3),([false,true,true],1,0),([true,true,true],0,1),([true,false,true],1,0)],[([true,false,false],0,4),([false,false,false],4,3),([false,false,true],3,1),([false,true,true],1,0),([false,true,false],0,1),([true,true,false],1,0),([true,true,true],0,1),([true,false,true],1,0)],[([true,false,false],0,1),([false,false],2,0),([false,true],0,4),([true,true],4,5),([true,false,true],2,0)],[([true,false,false],0,1),([true,true],2,0),([false,true],0,1),([false,false],1,5),([true,false,true],2,0)],[([true,false,false],0,1),([true,true,false],1,0),([false],1,3),([true,true,true],0,4),([true,false,true],4,0)],[([true,false,false],0,1),([false,false],2,3),([false,true,true],1,0),([false,true,false],0,1),([true,true,false],1,0),([true,true,true],0,4),([true,false,true],4,0)],[([true,false,false],0,7),([true,true,false],7,0),([false],1,3),([true,true,true],0,1),([true,false,true],1,0)],[([true,false,false],0,1),([true,true],2,0),([false,true],0,4),([false,false],4,3),([true,false,true],1,0)]]),
  (0,4,[[([false,false,false],0,1),([false,true],2,0),([true,true],0,1),([true,false],1,3),([false,false,true],1,0)],[([false,false,false],0,1),([false,true,false],1,0),([true],1,3),([false,true,true],0,1),([false,false,true],1,0)],[([false,false,false],0,1),([false,true],2,0),([true,true],0,2),([true,false,false],1,0),([true,false,true],0,1),([false,false,true],1,0)],[([false,false,false],0,1),([true],4,3),([false,true],1,3),([false,false,true],1,0)],[([false,false,false],0,2),([false,true],4,0),([true,true],0,1),([true,false],1,5),([false,false,true],2,0)],[([false,false,false],0,1),([false,true],2,0),([true,true],0,1),([true,false],1,5),([false,false,true],2,0)],[([false,false,false],0,4),([false,true,false],4,0),([true],1,3),([false,true,true],0,1),([false,false,true],1,0)],[([false,false,false],0,2),([false,true,false],2,0),([true],1,3),([false,true,true],0,1),([false,false,true],1,0)],[([false,false,false],0,4),([false,true,false],4,3),([false,true,true],3,1),([true,true,true],1,0),([true,true,false],0,1),([true,false],2,3),([false,false,true],1,0)],[([false,false,false],0,1),([true],4,3),([false,true],1,5),([false,false,true],2,0)],[([false,false,false],0,7),([false,true,false],7,0),([true],1,3),([false,true,true],0,1),([false,false,true],1,0)]]),
  (0,7,[[([false],0,2),([true,false],1,0),([true,true],0,1)],[([false],0,1),([true],1,3)],[([false],0,1),([true,true,false],0,1),([true,false,false],1,0),([true,false,true],0,1),([true,true,true],1,0)],[([false],0,4),([true],4,3)],[([false],0,1),([true,true,false],0,1),([true,false],2,3),([true,true,true],1,0)],[([false,false,false],0,1),([false,true],2,5),([false,false,true],2,0),([true,false],1,0),([true,true],0,1)]]),
  (2,6,[[([false,true,false],0,1),([true],5,2),([false,false],1,3),([false,true,true],1,0)],[([false,true,false],0,1),([false,false,false],1,0),([true],0,2),([false,false,true],0,1),([false,true,true],1,0)],[([false,true,false],0,1),([false,false],2,0),([true],0,7),([false,true,true],1,0)],[([false,true,false],0,1),([false,false],2,0),([true,false],0,2),([true,true,false],1,0),([true,true,true],0,1),([false,true,true],1,0)],[([false,true,false],0,2),([false,false,false],2,0),([true],0,2),([false,false,true],0,2),([false,true,true],2,0)],[([false,true,false],0,1),([true,true],2,0),([true,false],0,1),([false,false],1,3),([false,true,true],1,0)],[([false,true,false],0,1),([false,false,false],1,0),([false,false,true],0,1),([true,false],3,2),([true,true,false],1,0),([true,true,true],0,1),([false,true,true],1,0)],[([false,true,false],0,1),([false,false],2,3),([true,false],3,2),([true,true,false],1,0),([true,true,true],0,1),([false,true,true],1,0)],[([false,true,false],0,1),([false,false],2,0),([true,false],0,1),([true,true],1,3),([false,true,true],1,0)],[([false,true,false],0,1),([true,true],2,0),([true,false],0,4),([false,false],4,3),([false,true,true],1,0)],[([false,true,false],0,2),([false,false],4,3),([true,false],3,1),([true,true],1,3),([false,true,true],1,0)],[([false,true,false],0,4),([false,false,false],4,0),([true],0,2),([false,false,true],0,1),([false,true,true],1,0)],[([false,true,false],0,2),([false,false],4,3),([true,false],3,4),([true,true],4,3),([false,true,true],1,0)],[([false,true,false],0,1),([false,false,false],1,0),([false,false,true],0,1),([true,false],3,1),([true,true],1,3),([false,true,true],1,0)]])]
def many483807 : List Claim := [
  (1,2,[[([true],0,2),([false],2,1)]])]
def many538169 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (0,2,[[([false,false],0,3),([true,false],3,0),([true,true],0,3),([false,true],3,0)],[([false,false],0,3),([true,false],3,0),([true,true],0,5),([false,true],5,0)],[([false,false],0,3),([true,false],3,0),([true,true],0,5),([false,true,true],2,1),([false,true,false],1,0)]])]
def many650513 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (2,5,[[([false,true,false],0,3),([false,false,false],3,0),([false,false,true],0,3),([false,true,true],3,0),([true,true],1,0),([true,false],0,1)],[([false],1,0),([true],0,2)]]),
  (0,2,[[([false,false],0,1),([true,false],1,0),([true,true],0,1),([false,true],1,0)]]),
  (1,5,[[([true,false,false],0,3),([false,false],6,1),([false,true],1,0),([true,true,false],0,3),([true,true,true],3,5),([true,false,true],5,0)],[([true,false,false],0,3),([true,true],6,1),([false,true],1,0),([false,false,false],0,3),([false,false,true],3,5),([true,false,true],5,0)],[([true,false,false],0,3),([false,false],6,1),([false,true],1,6),([true,true,false],3,0),([true,true,true],0,3),([true,false,true],3,0)],[([true,false,false],0,3),([true,true],6,1),([false,true],1,6),([false,false,false],3,0),([false,false,true],0,3),([true,false,true],3,0)],[([true,false,false],0,3),([true,true],6,1),([false,true],1,0),([false,false,false],0,5),([false,false,true],5,3),([true,false,true],3,0)]])]
def many510052 : List Claim := [
  (0,1,[[([false],0,2),([true,false,true],0,1),([true,true,true],1,0),([true,true,false],0,1),([true,false,false],1,0)],[([false],0,1),([true],1,0)],[([false],0,2),([true],2,0)]]),
  (0,4,[[([false,false,false],0,1),([false,true,false],1,0),([true,true,false],0,1),([true,false,false],1,0),([true,false,true],0,1),([true,true,true],1,0),([false,true,true],0,5),([false,false,true],5,0)],[([false,false,false],0,1),([false,true,false],1,0),([true],1,3),([false,true,true],0,5),([false,false,true],5,0)],[([false,false,false],0,1),([true],4,3),([false,true],1,7),([false,false,true],3,0)],[([false,false,false],0,1),([true],4,5),([false,true],2,7),([false,false,true],3,0)],[([false,false,false],0,1),([true],4,5),([false,true,false],1,0),([false,true,true],0,3),([false,false,true],3,0)]]),
  (1,3,[[([true,false],0,1),([false],2,3),([true,true],1,0)],[([true,false],0,1),([false,false],1,7),([false,true],7,1),([true,true],1,0)],[([true,false],0,1),([false,false],1,7),([false,true],7,1),([true,true,true],0,4),([true,true,false],4,0)],[([true,false],0,7),([false,false],7,1),([false,true],1,7),([true,true],7,0)],[([true,false,false],0,4),([false,false,false],4,0),([false,false,true],0,3),([true,false,true],3,4),([true,true,true],4,0),([false,true],1,2),([true,true,false],1,0)],[([true,false],0,1),([false,false],1,2),([false,true],2,1),([true,true],1,0)]]),
  (1,6,[[([true],0,2),([false],2,3)],[([true,false,false],0,1),([true,true,false],1,0),([true,true,true],0,1),([true,false,true],1,0),([false],2,3)],[([true],0,2),([false,false],1,2),([false,true],2,1)],[([true],0,1),([false,true,false],0,1),([false,false,false],1,0),([false,false,true],0,5),([false,true,true],5,0)],[([true],0,1),([false,true,false],0,1),([false,false],2,7),([false,true,true],3,0)],[([true,false,false],0,1),([false,false],2,1),([true,false,true],0,1),([true,true],3,4),([false,true],4,1)]])]
def many487613 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (2,5,[[([false,true,false],0,3),([false,false,false],3,2),([false,false,true],2,3),([false,true,true],3,0),([true,true],1,0),([true,false],0,1)],[([false],1,0),([true],0,2)]]),
  (1,3,[[([true,false],0,1),([false,false],1,0),([false,true],0,1),([true,true],1,0)]])]
def many819029 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (0,7,[[([false],0,4),([true],4,3)],[([false],0,1),([true],1,3)]]),
  (0,2,[[([false,false],0,2),([true,false],2,0),([true,true],0,2),([false,true],2,0)],[([false,false],0,1),([true,false],1,3),([true,true],3,2),([false,true],2,0)]])]
def many644897 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (1,3,[[([true,false],0,1),([false,false],1,0),([false,true],0,1),([true,true],1,0)],[([true,false],0,7),([false,false],7,0),([false,true],0,1),([true,true],1,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,2),([true,true],2,0)]]),
  (0,7,[[([false],0,2),([true,false],1,0),([true,true],0,1)],[([false],0,1),([true],1,3)],[([false],0,1),([true,true,false],0,1),([true,false],2,3),([true,true,true],1,0)]])]
def many538107 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (1,3,[[([true,false,false],0,2),([false,false,false],2,0),([false,true],0,3),([false,false,true],1,2),([true,false,true],2,0),([true,true],1,0)],[([true,false],0,1),([false],2,5),([true,true],2,0)]]),
  (0,2,[[([false,false],0,3),([true,false],3,1),([true,true],1,3),([false,true],3,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,true],0,1),([true,false,true],0,2),([false,false,true],2,1),([false,true],3,0)],[([false,false],0,3),([true,false],3,1),([true,true],1,5),([false,true,true],2,1),([false,true,false],1,0)],[([false,false,false],0,1),([false,false,true],1,2),([true,false],5,1),([true,true],1,5),([false,true,true],2,1),([false,true,false],1,0)],[([false,false],0,3),([true,false],3,4),([true,true],4,3),([false,true],3,0)]])]
def many807797 : List Claim := [
  (0,1,[[([false],0,7),([true],7,0)],[([false],0,1),([true],1,0)]]),
  (3,4,[[([true,true,false],0,2),([true,false,false],2,0),([true,false,true],0,2),([true,true,true],2,0),([false],3,2)],[([true],1,3),([false,true],1,0),([false,false],0,1)]])]
def many313480 : List Claim := [
  (0,3,[[([false,false,false],0,0),([false,true],0,1),([false,false,true],0,0),([true,false],1,0),([true,true,false],0,0)]]),
  (0,6,[[([false,false],0,1),([true],2,1),([false,true],0,1)]])]
def many481999 : List Claim := [
  (0,3,[[([false],0,2),([true],2,1)],[([false],0,7),([true],7,1)],[([false,false,false],0,2),([false,true,false],2,0),([false,true,true],0,2),([false,false,true],2,0),([true],2,1)],[([false],0,2),([true,false],1,3),([true,true],3,0)],[([false,false,false],0,1),([false,true,false],1,0),([false,true,true],0,1),([false,false,true],1,0),([true],2,1)]])]
def many481995 : List Claim := [
  (1,3,[[([true,false],0,1),([false],2,5),([true,true,false],1,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,4),([true,true,false],2,0)],[([true,false],0,1),([false,false],1,3),([false,true,true],1,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,2),([true,true,false],1,0)]]),
  (0,1,[[([false,false,false],0,1),([false,true,false],1,0),([false,true,true],0,1),([false,false,true],1,0),([true],2,0)],[([false],0,2),([true],2,0)],[([false],0,1),([true,true,false],0,2),([true,false],4,0)],[([false],0,1),([true],1,0)]]),
  (0,2,[[([false,false,false],0,1),([true],4,6),([false,false,true],1,0),([false,true],1,0)],[([false,false],0,2),([true],4,5),([false,true],2,0)],[([false,false],0,1),([true,false],1,0),([true,true,false],0,2),([false,true],4,0)],[([false,false],0,7),([true,false],7,0),([true,true,false],0,1),([false,true],2,0)],[([false,false],0,1),([true,false],1,0),([true,true,false],0,1),([false,true],2,0)]]),
  (3,4,[[([true,true,false],0,1),([true,false],2,0),([false],0,2)],[([true],1,0),([false],0,2)],[([true,true,false],0,2),([true,false],4,0),([false],0,2)],[([true],1,0),([false,false,false],0,1),([false,true,false],1,0),([false,true,true],0,1),([false,false,true],1,0)],[([true],1,0),([false,false,false],0,4),([false,true,false],4,0),([false,true,true],0,1),([false,false,true],1,0)],[([true],1,0),([false,false,false],0,1),([false,true],2,5),([false,false,true],2,0)]]),
  (1,5,[[([true,false,false],0,1),([true,true,false],1,0),([false,true],0,1),([false,false],1,3),([true,false,true],1,0)],[([true,false,false],0,1),([true,true,false],1,0),([false,true],0,2),([false,false],2,5),([true,false,true],2,0)],[([true,false,false],0,2),([true,true,false],2,0),([false,true],0,1),([false,false],1,5),([true,false,true],2,0)],[([true,false,false],0,1),([true,true,false],1,0),([false,true],0,2),([false,false,false],1,0),([false,false,true],0,1),([true,false,true],1,0)],[([true,false,false],0,1),([true,true,false],1,0),([false,true],0,1),([false,false],1,5),([true,false,true],2,0)],[([true,false,false],0,1),([true,true,false],1,0),([false,true],0,4),([false,false],4,3),([true,false,true],1,0)]]),
  (2,6,[[([false,true,false],0,1),([false,false,false],1,0),([true],0,2),([false,false,true],0,1),([false,true,true],1,0)],[([false,true,false],0,1),([true],5,4),([false,false],2,5),([false,true,true],2,0)],[([false,true,false],0,2),([true,true,false],2,0),([true,false],0,1),([false,false],1,5),([false,true,true],2,0)],[([false,true,false],0,1),([true],5,4),([false,false],2,3),([false,true,true],1,0)],[([false,true,false],0,1),([true,true,false],1,0),([true,false],0,4),([false,false],4,3),([false,true,true],1,0)]])]
def many482900 : List Claim := [
  (0,3,[[([false],0,6),([true,false,true],1,0),([true,false,false],0,1),([true,true,false],1,0)],[([false,false,false],0,1),([false,true],2,1),([false,false,true],0,1),([true,false,true],1,0),([true,false,false],0,1),([true,true,false],1,0)],[([false,false,false],0,1),([false,true],2,1),([false,false,true],0,2),([true,false],5,2),([true,true,false],1,0)]]),
  (0,5,[[([false],0,6),([true],6,2)],[([false,false],0,1),([false,true],1,2),([true,true,false],1,0),([true,false],0,1)]])]
def many482175 : List Claim := [
  (1,3,[[([true,false],0,1),([false],2,5),([true,true,false],1,0)]]),
  (0,1,[[([false],0,1),([true],1,0)]]),
  (0,2,[[([false,false],0,1),([true,false],1,0),([true,true,false],0,1),([false,true],2,0)]]),
  (1,5,[[([true,false,false],0,5),([true,true,false],5,1),([false,true],2,0),([false,false,false],0,1),([false,false,true],1,5),([true,false,true],5,0)]]),
  (2,6,[[([false,true,false],0,1),([false,false,false],1,0),([true],0,2),([false,false,true],0,1),([false,true,true],1,0)]])]
def many483080 : List Claim := [
  (0,3,[[([false],0,5),([true],5,1)],[([false,false],0,1),([false,true],1,2),([true],5,1)]]),
  (0,5,[[([false],0,5),([true,true,false],1,0),([true,false],0,1)],[([false,false],0,1),([false,true],1,2),([true,true,false],1,0),([true,false],0,1)]])]
def many482177 : List Claim := [
  (1,3,[[([true,false],0,1),([false,false],1,0),([false,true],0,1),([true,true],1,0)]]),
  (0,1,[[([false],0,1),([true],1,0)]]),
  (0,2,[[([false,false],0,1),([true,false],1,0),([true,true],0,1),([false,true],1,0)]]),
  (1,5,[[([true,false,false],0,5),([false,false,false],5,1),([false,false,true],1,0),([false,true],1,0),([true,true,false],0,1),([true,true,true],1,5),([true,false,true],5,0)],[([true,false,false],0,5),([true,true,false],5,1),([false,true,false],1,0),([false,false],0,1),([false,true,true],0,1),([true,true,true],1,5),([true,false,true],5,0)],[([true,false,false],0,3),([true,true,false],3,1),([true,true,true],1,0),([false,true],1,0),([false,false],0,7),([true,false,true],3,0)],[([true,false,false],0,3),([false,false,false],3,2),([false,false,true],2,0),([false,true],1,0),([true,true],0,7),([true,false,true],3,0)],[([true,false,false],0,3),([false,false,false],3,1),([false,false,true],1,0),([false,true],1,0),([true,true],0,7),([true,false,true],3,0)],[([true,false,false],0,3),([true,true,false],3,1),([false,true,false],1,0),([false,false],0,1),([false,true,true],0,1),([true,true,true],1,3),([true,false,true],3,0)],[([true,false,false],0,3),([false,false,false],3,4),([false,false,true],4,0),([false,true],1,0),([true,true],0,7),([true,false,true],3,0)]]),
  (2,6,[[([false,true,false],0,1),([false,false,false],1,0),([true],0,2),([false,false,true],0,1),([false,true,true],1,0)]])]
def many645077 : List Claim := [
  (1,3,[[([true,false],0,1),([false,false],1,0),([false,true],0,1),([true,true],1,0)]]),
  (0,1,[[([false],0,1),([true],1,0)]])]
def many482885 : List Claim := [
  (0,5,[[([false],0,6),([true,false],3,1)],[([false,false,false],0,1),([false,true],2,1),([false,false,true],0,1),([true,false],3,1)]]),
  (5,6,[[([true,false],1,0),([false],0,3)]])]
def many510232 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (1,5,[[([true,false,false],0,5),([false,false,false],5,1),([false,true,false],1,0),([true,true],0,1),([false,true,true],0,6),([false,false,true],6,5),([true,false,true],5,0)],[([true,false,false],0,3),([true,true,false],3,1),([true,true,true],1,0),([false,true],1,2),([false,false,false],1,0),([false,false,true],0,3),([true,false,true],3,0)],[([true,false,false],0,3),([false,false,false],3,1),([false,true,false],1,0),([true,true],0,7),([false,true,true],3,0),([false,false,true],0,3),([true,false,true],3,0)]])]
def many483065 : List Claim := [
  (0,5,[[([false],0,6),([true,false],3,1)],[([false,false,false],0,1),([false,true],2,1),([false,false,true],0,1),([true,false],3,1)]]),
  (5,6,[[([true,false],1,0),([false],0,3)]])]
def many482055 : List Claim := [
  (2,4,[[([false,true],0,2),([true],5,0),([false,false],0,1)]]),
  (1,2,[[([true],0,5),([false],5,1)]])]
def many486525 : List Claim := [
  (0,2,[[([false,false,false],0,1),([true],4,2),([false,false,true],0,2),([false,true],5,0)],[([false,false,false],0,1),([true],4,2),([false,false,true],0,1),([false,true],3,0)]]),
  (1,3,[[([true,false],0,1),([false,false],1,5),([false,true],5,6),([true,true,false],3,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,6),([true,true,false],3,0)]]),
  (0,4,[[([false,false,false],0,1),([true,false],2,0),([true,true,false],0,3),([false,true],6,5),([false,false,true],2,0)],[([false,false,false],0,1),([true,false],2,0),([true,true,false],0,3),([false,true,false],3,0),([false,true,true],0,1),([false,false,true],1,0)],[([false,false,false],0,1),([true],4,1),([false,true],0,3),([false,false,true],1,0)]])]
def many649427 : List Claim := [
  (0,2,[[([false,false],0,1),([true,false],1,0),([true,true],0,3),([false,true],3,0)],[([false,false],0,1),([true,false,true],0,1),([true,false,false],1,0),([true,true],0,3),([false,true],3,0)]]),
  (0,1,[[([false,false,false],0,3),([false,true,false],3,0),([true,true],0,3),([false,true,true],1,3),([false,false,true],3,0),([true,false],1,0)],[([false,false,false],0,3),([false,true,false],3,0),([true,true],0,3),([false,true,true],1,0),([false,false,true],0,3),([true,false],7,0)]])]
def many509175 : List Claim := [
  (4,5,[[([false],2,1),([true,true,false],0,2),([true,false,false],2,5),([true,false,true],5,0)],[([false],2,1),([true],1,2)]]),
  (0,4,[[([false,false,false],0,1),([true,false],2,4),([true,true,false],2,0),([false,true,false],0,1),([false,true,true],1,3),([false,false,true],3,0)],[([false,false,false],0,1),([true],4,1),([false,true,false],0,1),([false,true,true],1,3),([false,false,true],3,0)]]),
  (1,5,[[([true,false,false],0,1),([true,true,false],1,0),([false,true],0,2),([false,false,false],1,0),([false,false,true],0,5),([true,false,true],5,0)]]),
  (3,4,[[([true],1,4),([false,false,false],1,0),([false,true,false],0,1),([false,true,true],1,3),([false,false,true],3,0)]])]
def many509177 : List Claim := [
  (4,5,[[([false],2,1),([true],1,2)]]),
  (0,4,[[([false,false,false],0,1),([true,false],2,1),([true,true],1,0),([false,true,false],0,1),([false,true,true],1,3),([false,false,true],3,0)],[([false,false,false],0,1),([false,true],2,0),([true,true],0,2),([true,false,false],1,0),([true,false,true],0,3),([false,false,true],3,0)]]),
  (1,3,[[([true,false,false],0,1),([false,false,false],1,0),([false,true,false],0,1),([false,true,true],1,3),([false,false,true],3,5),([true,false,true],5,0),([true,true],1,0)],[([true,false,false],0,1),([false,false,false],1,0),([false,true],0,1),([false,false,true],0,5),([true,false,true],5,0),([true,true],1,0)],[([true,false,false],0,1),([false,false,false],1,0),([false,true],0,1),([false,false,true],0,3),([true,false,true],3,0),([true,true],1,0)]])]
def many514580 : List Claim := [
  (0,2,[[([false,false,false],0,1),([true],4,2),([false,false,true],0,3),([false,true],7,0)]]),
  (2,3,[[([false],1,2),([true],2,1)]]),
  (0,4,[[([false,false,false],0,1),([true],4,1),([false,true],0,7),([false,false,true],3,0)]])]
def many485990 : List Claim := [
  (2,4,[[([false],1,2)]])]
def many481998 : List Claim := [
  (1,4,[[([true],0,3),([false,true],1,0),([false,false],0,1)],[([true],0,5),([false],5,2)],[([true,false],0,1),([true,true],1,2),([false],5,2)],[([true,false],0,7),([true,true],7,2),([false],5,2)],[([true,false],0,7),([true,true],7,2),([false,true,false],1,0),([false,true,true],0,1),([false,false],3,1)],[([true,false],0,1),([true,true],1,2),([false,true,false],1,0),([false,true,true],0,1),([false,false],3,1)]]),
  (1,2,[[([true],0,6),([false,false],3,1),([false,true],1,0)],[([true],0,3),([false,true,true],0,1),([false,false,true],1,0),([false,false,false],0,1),([false,true,false],1,0)],[([true],0,5),([false],5,1)],[([true],0,3),([false],3,1)],[([true,false,false],0,1),([true,true],2,1),([true,false,true],0,1),([false,false],3,1),([false,true],1,0)]]),
  (1,7,[[([true,false],0,1),([false],2,5),([true,true],2,1)],[([true,false,false],0,4),([true,false,true],4,0),([false],2,5),([true,true],2,1)],[([true,false],0,1),([false],2,5),([true,true,false],1,5),([true,true,true],5,0)],[([true,false],0,7),([false,false],7,0),([false,true],0,2),([true,true],2,1)],[([true,false],0,1),([false,false],1,0),([false,true],0,2),([true,true],2,1)]])]
def many510050 : List Claim := [
  (0,4,[[([false,false,false],0,1),([true],4,5),([false,true,false],1,0),([false,true,true],0,5),([false,false,true],5,0)],[([false,false,false],0,1),([true],4,5),([false,true],2,7),([false,false,true],3,0)],[([false,false,false],0,2),([false,true],4,2),([true,true,false],1,0),([true,false],0,7),([false,false,true],3,0)],[([false,false,false],0,1),([true],4,5),([false,true,false],1,0),([false,true,true],0,3),([false,false,true],3,0)],[([false,false,false],0,2),([true,false],4,0),([true,true,false],0,1),([false,true,false],1,0),([false,true,true],0,3),([false,false,true],3,0)]]),
  (2,3,[[([false],1,0),([true],0,1)],[([false],1,0),([true,false],0,2),([true,true,false],1,0)],[([false],1,5),([true],5,1)]]),
  (3,4,[[([true],1,0),([false],0,2)],[([true,true,false],0,1),([true,false],2,0),([false],0,2)],[([true],1,5),([false,true],2,7),([false,false],7,1)],[([true,true,false],0,2),([true,false],4,0),([false],0,2)],[([true],1,5),([false,true,false],1,0),([false,true,true],0,3),([false,false],7,1)]])]
def many482355 : List Claim := [
  (0,2,[[([false,false],0,4),([true,false],4,0),([true,true,false],0,2),([false,true],4,0)],[([false,false,false],0,1),([true],4,6),([false,false,true],1,3),([false,true],7,0)]]),
  (0,4,[[([false,false,false],0,2),([false,true],4,0),([true,true,false],0,2),([true,false],4,5),([false,false,true],2,0)],[([false,false,false],0,2),([true,false],4,0),([true,true,false],0,2),([false,true,false],2,0),([false,true,true],0,2),([false,false,true],2,0)]]),
  (0,1,[[([false],0,1),([true,true,false],0,2),([true,false],4,0)]]),
  (1,3,[[([true,false],0,4),([false,false],4,0),([false,true],0,4),([true,true,false],2,0)],[([true,false],0,4),([false,false,false],2,0),([false,false,true],0,2),([false,true,true],2,0),([false,true,false],0,2),([true,true,false],2,0)]])]
def many484165 : List Claim := [
  (1,4,[[([true,false],0,4),([true,true,false],2,0),([false],1,2)],[([true],0,1),([false],1,2)]])]
def many482357 : List Claim := [
  (0,2,[[([false,false],0,4),([true,false],4,0),([true,true],0,1),([false,true],1,0)],[([false,false,false],0,2),([true,false],4,5),([false,false,true],2,0),([false,true,true],0,2),([true,true,true],2,0),([true,true,false],0,2),([false,true,false],2,0)],[([false,false,false],0,1),([true,false,false],1,2),([true,true,false],2,0),([true,true,true],0,2),([true,false,true],2,1),([false,false,true],1,3),([false,true],7,0)],[([false,false],0,1),([true,false],1,0),([true,true],0,1),([false,true],1,0)],[([false,false],0,1),([true],2,3),([false,true],1,0)],[([false,false,false],0,7),([true,false,false],7,2),([true,true],4,5),([true,false,true],2,7),([false,false,true],7,0),([false,true],1,0)]]),
  (0,4,[[([false,false,false],0,2),([false,true,false],2,0),([true],1,3),([false,true,true],0,2),([false,false,true],2,0)],[([false,false,false],0,1),([false,true],2,0),([true,true],0,4),([true,false],4,5),([false,false,true],2,0)],[([false,false,false],0,1),([true,false],2,0),([true,true],0,2),([false,true,false],1,0),([false,true,true],0,1),([false,false,true],1,0)],[([false,false,false],0,1),([false,true,false],1,0),([true],1,3),([false,true,true],0,1),([false,false,true],1,0)],[([false,false,false],0,1),([true],4,3),([false,true],1,3),([false,false,true],1,0)],[([false,false,false],0,7),([false,true,false],7,0),([true],1,3),([false,true,true],0,1),([false,false,true],1,0)]]),
  (1,3,[[([true,false],0,4),([false,false],4,0),([false,true],0,1),([true,true],1,0)],[([true,false],0,4),([false,false,false],2,0),([false,false,true],0,2),([false,true],5,1),([true,true],1,0)],[([true,false],0,1),([false],2,5),([true,true],2,0)],[([true,false],0,1),([false,false],1,0),([false,true],0,1),([true,true],1,0)],[([true,false],0,2),([false],4,3),([true,true],1,0)]]),
  (0,1,[[([false],0,7),([true],7,0)],[([false],0,4),([true],4,0)],[([false],0,1),([true],1,0)]])]
def many808157 : List Claim := [
  (0,2,[[([false,false],0,4),([true,false],4,0),([true,true],0,1),([false,true],1,0)],[([false,false],0,1),([true,false],1,0),([true,true],0,1),([false,true],1,0)]])]
def many483805 : List Claim := [
  (1,2,[[([true],0,2),([false],2,1)]])]
def many649607 : List Claim := [
  (0,2,[[([false,false],0,1),([true,false],1,0),([true,true],0,5),([false,true],5,0)]]),
  (0,1,[[([false,false],0,1),([true,false,true],0,5),([true,true,true],5,2),([false,true],5,0),([true,true,false],0,3),([true,false,false],3,0)],[([false,false,false],0,3),([false,true,false],3,0),([true,true],0,5),([false,true,true],2,3),([false,false,true],3,0),([true,false],1,0)]]),
  (2,3,[[([false],1,2),([true],2,1)],[([false],1,2),([true,false],1,5),([true,true],5,0)]])]
def many510035 : List Claim := [
  (0,1,[[([false],0,2),([true,false],1,0)],[([false],0,2),([true,false,true],0,4),([true,false,false],4,0)]]),
  (2,6,[[([false,true,false],0,1),([false,false,false],1,0),([true,false],0,1),([false,false,true],0,5),([false,true,true],5,0)],[([false,true,false],0,1),([false,false,false],1,0),([true,false],0,7),([false,false,true],3,5),([false,true,true],5,0)],[([false,true,false],0,1),([false,false,false],1,0),([true,false],0,1),([false,false,true],0,3),([false,true,true],3,0)]])]
def many482025 : List Claim := [
  (0,3,[[([false,false,false],0,1),([true,false],2,1),([false,false,true],0,4),([false,true,true],4,0),([false,true,false],0,4),([true,true,false],4,0)],[([false,false,false],0,1),([true,false],2,1),([false,false,true],0,1),([false,true,true],1,0),([false,true,false],0,4),([true,true,false],4,0)],[([false],0,2),([true],2,1)],[([false],0,2),([true,false],1,2),([true,true,false],1,0)]]),
  (0,6,[[([false,false],0,1),([true],2,1),([false,true],0,1)],[([false,false],0,1),([true],2,1),([false,true,false],0,4),([false,true,true],4,0)],[([false,false],0,1),([true],2,1),([false,true,false],0,1),([false,true,true],1,0)]]),
  (3,5,[[([true,true,false],0,4),([false,true,false],4,0),([false,true,true],0,4),([false,false,true],4,0),([false,false,false],0,1),([true,false],2,1)],[([true,true,false],0,4),([false,true,false],4,0),([false,true,true],0,1),([false,false,true],1,0),([false,false,false],0,1),([true,false],2,1)],[([true,true,false],0,4),([false,true,false],4,0),([false,true,true],0,4),([false,false,true],4,3),([false,false,false],3,2),([true,false],4,1)],[([true,true,false],0,1),([false,true],2,0),([false,false],0,2),([true,false],2,1)],[([true,true,false],0,1),([false,true],2,3),([false,false],3,4),([true,false],4,1)],[([true,true,false],0,2),([false,true],4,0),([false,false],0,2),([true,false],2,1)]]),
  (0,5,[[([false],0,1),([true],1,2)]]),
  (3,6,[[([true],1,2),([false,false],1,0),([false,true],0,1)],[([true],1,2),([false,false],1,0),([false,true,false],0,4),([false,true,true],4,0)],[([true],1,2),([false,false],1,0),([false,true,false],0,1),([false,true,true],1,0)]])]
def many644927 : List Claim := [
  (0,3,[[([false],0,2),([true],2,1)]]),
  (3,6,[[([true],1,2),([false,false],1,0),([false,true,false],0,4),([false,true,true],4,0)],[([true,true,false],0,4),([true,false,false],4,0),([false,false],0,1),([true,false,true],0,5),([true,true,true],5,1),([false,true],3,1)],[([true],1,2),([false,false],1,0),([false,true],0,1)]])]
def many644925 : List Claim := [
  (0,3,[[([false],0,2),([true],2,1)]]),
  (0,6,[[([false,false,false],0,3),([false,false,true],3,5),([true,false,true],5,0),([true,false,false],0,4),([true,true,false],4,5),([false,true,false],5,1),([false,true,true],1,0)]]),
  (3,5,[[([true,true,false],0,4),([true,false,false],4,3),([false,false,false],3,0),([false,true],0,7),([false,false,true],3,5),([true,false,true],5,0)]]),
  (3,6,[[([true,true,false],0,4),([true,false,false],4,0),([true,false,true],0,5),([false,false,true],5,0),([false,false,false],0,5),([false,true,false],5,1),([false,true,true],1,0)]])]
def many547165 : List Claim := [
  (0,1,[[([false],0,5),([true,true,false],1,2),([true,false],4,0)]]),
  (1,6,[[([true],0,5),([false],5,3)]]),
  (1,5,[[([true,false,false],0,1),([true,true,false],1,2),([false,true],4,0),([false,false,false],0,7),([false,false,true],7,1),([true,false,true],1,0)]])]
def many491055 : List Claim := [
  (0,1,[[([false,false,false],0,7),([false,false,true],7,0),([false,true],1,2),([true,true,false],1,2),([true,false],4,0)],[([false,false],0,1),([false,true,true],0,1),([false,true,false],1,2),([true,true,false],2,1),([true,false],2,0)],[([false,false,false],0,1),([false,false,true],1,0),([false,true],1,4),([true,true,false],2,1),([true,false],2,0)],[([false,false,false],0,1),([false,false,true],1,0),([false,true],1,2),([true,true,false],1,2),([true,false],4,0)]]),
  (1,6,[[([true],0,5),([false],5,3)],[([true],0,5),([false,true,false],1,2),([false,false],4,3),([false,true,true],1,0)],[([true],0,5),([false,true,false],1,2),([false,false,false],2,0),([false,false,true],0,1),([false,true,true],1,0)],[([true],0,5),([false,true,false],1,4),([false,false,false],4,0),([false,false,true],0,1),([false,true,true],1,0)],[([true],0,5),([false,true,false],1,2),([false,false,false],2,0),([false,false,true],0,4),([false,true,true],4,0)],[([true,false],0,2),([true,true,false],1,2),([false,true,false],2,1),([false,false,false],1,0),([false,false,true],0,4),([false,true,true],4,0)]])]
def many547167 : List Claim := [
  (0,1,[[([false],0,3),([true],3,0)]])]
def many536355 : List Claim := [
  (0,1,[[([false],0,5),([true],5,0)]]),
  (1,3,[[([true,false],0,3),([false],6,5),([true,true,false],1,0)]]),
  (0,2,[[([false,false],0,3),([true,false],3,0),([true,true,false],0,1),([false,true],2,0)]])]
def many536357 : List Claim := [
  (0,1,[[([false],0,5),([true],5,0)]]),
  (2,3,[[([false,true,false],0,1),([false,false,false],1,0),([true,false],0,3),([false,false,true],1,2),([false,true,true],2,0),([true,true,true],0,2),([true,true,false],2,0)],[([false,true,false],0,2),([false,false,false],2,0),([true,false],0,3),([false,false,true],1,2),([false,true,true],2,0),([true,true,true],0,2),([true,true,false],2,0)],[([false,true,false],0,1),([false,false,false],1,0),([true,false],0,3),([false,false,true],1,2),([false,true,true],2,0),([true,true,true],0,1),([true,true,false],1,0)]])]
def many650510 : List Claim := [
  (0,3,[[([false,false,false],0,3),([false,true,false],3,0),([false,true,true],0,3),([false,false,true],3,0),([true],2,1)],[([false,false,false],0,3),([false,true],6,1),([false,false,true],0,3),([true,false,true],3,0),([true,false,false],0,3),([true,true,false],3,0)]]),
  (0,5,[[([false],0,1),([true],1,2)]]),
  (0,6,[[([false,false],0,1),([true],2,1),([false,true],0,1)]])]
def many538105 : List Claim := [
  (1,3,[[([true,false],0,1),([false],2,5),([true,true,false],1,0)]])]
def many514582 : List Claim := [
  (0,2,[[([false,false,false],0,1),([true,false,false],1,0),([true,true],0,3),([true,false,true],1,0),([false,false,true],0,3),([false,true],7,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,true],0,3),([true,false,true],1,3),([false,false,true],3,0),([false,true],1,0)]]),
  (1,3,[[([true,false],0,1),([false,false],1,2),([false,true],2,5),([true,true],5,0)],[([true,false],0,2),([false,false],2,1),([false,true],1,3),([true,true],3,0)]])]
def many493229 : List Claim := [
  (0,1,[[([false,false],0,2),([false,true],2,0),([true],1,0)],[([false,false],0,1),([false,true],1,3),([true],7,0)]]),
  (2,3,[[([false,true],0,2),([false,false],2,0),([true],0,1)]]),
  (0,7,[[([false,false],0,2),([false,true],2,0),([true],1,3)]]),
  (0,2,[[([false,false],0,1),([true,false],1,3),([true,true],3,2),([false,true],2,0)],[([false,false],0,2),([true,false],2,0),([true,true],0,2),([false,true],2,0)]])]
def many816857 : List Claim := [
  (0,1,[[([false],0,3),([true],3,0)]]),
  (1,5,[[([true,false,false],0,1),([true,true],2,1),([false,true],1,2),([false,false,false],1,7),([false,false,true],7,1),([true,false,true],1,0)],[([true,false,false],0,2),([true,true,false],2,1),([false],5,3),([true,true,true],0,1),([true,false,true],1,0)],[([true,false,false],0,2),([true,true,false],2,1),([false],5,3),([true,true,true],0,4),([true,false,true],4,0)]]),
  (1,6,[[([true],0,5),([false],5,3)]])]
def many483809 : List Claim := [
  (0,1,[[([false,false,false],0,1),([false,true,false],1,0),([true,true],0,3),([false,true,true],1,2),([false,false,true],2,0),([true,false],1,0)],[([false,false],0,1),([true,false,true],0,2),([true,true,true],2,1),([false,true],3,0),([true,true,false],0,2),([true,false,false],2,0)],[([false,false,false],0,2),([false,true,false],2,0),([true,true],0,3),([false,true,true],1,2),([false,false,true],2,0),([true,false],1,0)]]),
  (0,2,[[([false,false],0,1),([true,false],1,0),([true,true],0,3),([false,true],3,0)],[([false,false],0,1),([true],2,7),([false,true],3,0)]]),
  (1,5,[[([true,false,false],0,1),([false],4,1),([true,true],0,3),([true,false,true],1,0)],[([true,false,false],0,2),([false,false],4,0),([false,true],0,3),([true,true],3,5),([true,false,true],2,0)],[([true,false,false],0,7),([true,true,false],7,0),([false],1,7),([true,true,true],1,2),([true,false,true],2,0)]])]
def many807795 : List Claim := [
  (0,2,[[([false,false],0,4),([true,false],4,6),([true,true,false],3,1),([false,true],2,0)],[([false,false],0,2),([true],4,5),([false,true],2,0)]]),
  (4,5,[[([false,false],1,3),([false,true],3,4),([true,true,false],2,0),([true,false],0,1)],[([false,false],1,0),([false,true],0,2),([true,true,false],1,0),([true,false],0,1)]])]
def many482059 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (0,2,[[([false,false],0,1),([true],2,5),([false,true],2,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,true],0,3),([true,false,true],1,2),([false,false,true],2,0),([false,true,true],0,2),([false,true,false],2,0)],[([false,false,false],0,2),([false,false,true],2,0),([false,true,true],0,2),([true,true,true],2,1),([true,false],3,0),([true,true,false],0,1),([false,true,false],1,0)],[([false,false,false],0,1),([false,false,true],1,0),([false,true,true],0,1),([true,true,true],1,2),([true,false],5,0),([true,true,false],0,1),([false,true,false],1,0)],[([false,false,false],0,2),([false,false,true],2,0),([false,true,true],0,4),([true,true,true],4,2),([true,false],5,0),([true,true,false],0,1),([false,true,false],1,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,true],0,3),([true,false,true],1,4),([false,false,true],4,0),([false,true,true],0,2),([false,true,false],2,0)]])]
def many817217 : List Claim := [
  (0,1,[[([false],0,3),([true],3,0)],[([false],0,3),([true,true],1,2),([true,false],2,0)]]),
  (0,7,[[([false],0,5),([true],5,3)]])]
def many482903 : List Claim := [
  (0,1,[[([false],0,3),([true],3,0)],[([false,false],0,1),([false,true],1,2),([true],5,0)]]),
  (1,3,[[([true,false,false],0,1),([false,false,false],1,0),([false,false,true],0,1),([true,false,true],1,0),([true,true,true],0,0),([false,true],1,2),([true,true,false],1,0)],[([true,false],0,1),([true,true,true],0,5),([false,true,true],5,0),([false,false],1,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false],0,1),([true,true,true],0,3),([false,true,true],3,0),([false,false],1,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false],0,7),([true,true,true],3,0),([false,true,true],0,3),([false,false],7,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false,false],0,2),([false,false],4,3),([true,false,true],1,3),([true,true,true],3,0),([false,true],1,2),([true,true,false],1,0)]]),
  (2,5,[[([false,true,false],0,1),([true,true],2,1),([false,true,true],0,0),([false,false],1,0),([true,false],0,1)],[([false,true,false],0,1),([true,true,false],1,0),([true,true,true],0,5),([false,true,true],5,0),([false,false],1,0),([true,false],0,1)],[([false,true,false],0,1),([true,true,false],1,0),([true,true,true],0,3),([false,true,true],3,0),([false,false],1,0),([true,false],0,1)],[([false,true,false],0,1),([true,true],2,1),([false,true,true],0,3),([false,false],7,0),([true,false],0,1)],[([false,true,false],0,1),([true,true],2,1),([false,true,true],0,3),([false,false],7,0),([true,false,false],0,4),([true,false,true],4,0)]]),
  (0,2,[[([false,false],0,1),([false,true,true],0,0),([true,true,true],0,0),([true,false],1,0),([true,true,false],0,1),([false,true,false],1,0)],[([false,false],0,1),([false,true,true],0,5),([true,true,true],5,0),([true,false],1,0),([true,true,false],0,1),([false,true,false],1,0)],[([false,false],0,1),([false,true,true],0,3),([true,true,true],3,0),([true,false],1,0),([true,true,false],0,1),([false,true,false],1,0)],[([false,false,false],0,1),([true,false],2,3),([false,false,true],1,0),([false,true,true],0,3),([true,true],7,2),([false,true,false],1,0)],[([false,false,false],0,2),([true,false],4,3),([false,false,true],1,3),([false,true,true],3,0),([true,true],1,2),([false,true,false],1,0)]])]
def many644895 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]])]
def many819027 : List Claim := [
  (1,7,[[([true,false],0,2),([false,false],2,0),([false,true],0,2),([true,true],2,1)]]),
  (2,7,[[([false],1,0),([true],0,3)],[([false],1,5),([true],5,3)],[([false],1,0),([true,false],0,2),([true,true],2,1)]]),
  (2,4,[[([false,true],0,2),([true,true],2,1),([true,false],1,3),([false,false],3,1)],[([false,true],0,2),([true],5,0),([false,false],0,1)],[([false,true],0,2),([true],5,6),([false,false],3,1)]]),
  (1,2,[[([true],0,3),([false],3,1)],[([true],0,5),([false],5,1)],[([true,false],0,2),([true,true],2,1),([false],3,1)]])]
def many819025 : List Claim := [
  (1,2,[[([true],0,5),([false],5,1)]]),
  (1,4,[[([true],0,5),([false,true],2,3),([false,false],3,1)],[([true],0,5),([false,true],2,0),([false,false],0,1)]])]
def many644898 : List Claim := [
  (1,2,[[([true],0,3),([false],3,1)]])]
def many313470 : List Claim := [
  (0,2,[[([false,false,false],0,0),([true,false],0,1),([false,false,true],0,0),([false,true],1,0)]]),
  (2,6,[[([false,true,false],0,0),([false,false,false],0,0),([true,false],0,1),([false,false,true],0,0),([false,true,true],0,0)]]),
  (4,6,[[([false,false,true],0,0),([true,false],1,0),([false,false,false],0,0),([false,true],0,1)]]),
  (0,1,[[([false],0,2),([true,false],1,0)]])]
def many481980 : List Claim := [
  (0,2,[[([false,false,false],0,1),([true,false,false],1,0),([true,false,true],0,1),([false,false,true],1,0),([false,true],1,0)],[([false,false,false],0,1),([true,false],2,5),([false,false,true],2,0),([false,true],1,0)],[([false,false,false],0,2),([true,false,false],2,0),([true,false,true],0,2),([false,false,true],2,0),([false,true],1,0)],[([false,false,false],0,4),([true,false,false],4,0),([true,false,true],0,1),([false,false,true],1,0),([false,true],1,0)],[([false,false,false],0,4),([true,false,false],4,3),([true,false,true],3,1),([false,false,true],1,0),([false,true],1,0)],[([false,false,false],0,7),([true,false,false],7,0),([true,false,true],0,1),([false,false,true],1,0),([false,true],1,0)]]),
  (0,1,[[([false],0,2),([true,false],1,0)],[([false,false,false],0,1),([false,true,false],1,0),([false,true,true],0,1),([false,false,true],1,0),([true,false],1,0)],[([false,false,false],0,4),([false,true,false],4,0),([false,true,true],0,1),([false,false,true],1,0),([true,false],1,0)],[([false,false,false],0,1),([false,true],2,5),([false,false,true],2,0),([true,false],1,0)]]),
  (4,5,[[([false],2,0),([true,false],0,1)],[([false,false,true],0,1),([false,true,true],1,0),([false,true,false],0,1),([false,false,false],1,0),([true,false],0,1)],[([false,false,true],0,1),([false,true,true],1,0),([false,true,false],0,4),([false,false,false],4,0),([true,false],0,1)],[([false,false,true],0,2),([false,true],5,2),([false,false,false],1,0),([true,false],0,1)],[([false,false,true],0,1),([false,true],3,4),([false,false,false],2,0),([true,false],0,1)]]),
  (4,6,[[([false,false,true],0,1),([true,false,true],1,0),([true,false,false],0,1),([false,false,false],1,0),([false,true],0,1)],[([false,false,true],0,2),([true,false],5,2),([false,false,false],1,0),([false,true],0,1)],[([false,false,true],0,2),([true,false,true],2,0),([true,false,false],0,2),([false,false,false],2,0),([false,true],0,1)],[([false,false,true],0,1),([true,false],3,4),([false,false,false],2,0),([false,true],0,1)],[([false,false,true],0,1),([true,false,true],1,0),([true,false,false],0,4),([false,false,false],4,0),([false,true],0,1)],[([false,false,true],0,1),([true,false,true],1,3),([true,false,false],3,4),([false,false,false],4,0),([false,true],0,1)],[([false,false,true],0,1),([true,false,true],1,0),([true,false,false],0,7),([false,false,false],7,0),([false,true],0,1)]])]
def many650490 : List Claim := [
  (0,2,[[([false,false,false],0,3),([true,false,false],3,0),([true,false,true],0,3),([false,false,true],3,0),([false,true],1,0)]]),
  (0,1,[[([false],0,2),([true,false],1,0)],[([false,false,false],0,3),([false,true,false],3,0),([false,true,true],0,3),([false,false,true],3,0),([true,false],1,0)]]),
  (4,5,[[([false],2,0),([true,false],0,1)],[([false,false,true],0,3),([false,true,true],3,0),([false,true,false],0,3),([false,false,false],3,0),([true,false],0,1)]]),
  (4,6,[[([false,false,true],0,3),([true,false,true],3,0),([true,false,false],0,3),([false,false,false],3,0),([false,true],0,1)]]),
  (1,5,[[([true,false,false],0,3),([false,false,false],3,0),([false,true],0,1),([false,false,true],0,3),([true,false,true],3,0)]])]
def many509520 : List Claim := [
  (0,4,[[([false],0,2)]])]
def many622435 : List Claim := [
  (1,5,[[([true,false,false],0,3),([false,false,false],3,0),([false,true],0,5),([false,false,true],2,5),([true,false,true],5,0)]]),
  (0,1,[[([false],0,2),([true,false],1,0)]]),
  (0,2,[[([false,false,false],0,3),([true,false,false],3,0),([true,false,true],0,5),([false,false,true],5,2),([false,true],5,0)]])]
def many538090 : List Claim := [
  (1,5,[[([true,false,false],0,1),([false,false,false],1,0),([false,true],0,3),([false,false,true],1,2),([true,false,true],2,0)]])]
def many644880 : List Claim := [
  (0,1,[[([false],0,2),([true,false],1,0)]])]
def many482040 : List Claim := [
  (2,4,[[([false,true],0,2),([false,false,false],1,0),([true,false],0,3),([false,false,true],1,0)]]),
  (1,2,[[([true,false,false],0,1),([true,false,true],1,2),([false,false],5,2),([false,true],2,0)],[([true,false],0,5),([false,false],5,1),([false,true],1,0)],[([true,false],0,3),([false,false],3,1),([false,true],1,0)]]),
  (1,4,[[([true,false],0,3),([false],6,2)]])]
def many483083 : List Claim := [
  (0,1,[[([false],0,3),([true],3,0)],[([false],0,3),([true,true],1,2),([true,false],2,0)]]),
  (0,7,[[([false],0,5),([true],5,3)],[([false,false],0,1),([false,true],1,2),([true],5,3)],[([false,false,false],0,1),([false,true],2,1),([false,false,true],0,2),([true,false],5,2),([true,true],2,1)]]),
  (1,3,[[([true,false,false],0,5),([false,false,false],5,1),([false,false,true],1,0),([true,false,true],0,5),([true,true,true],5,0),([false,true],1,2),([true,true,false],1,0)],[([true,false],0,1),([true,true,true],0,6),([false,true,true],6,0),([false,false],1,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false],0,1),([true,true,true],0,5),([false,true,true],5,0),([false,false],1,0),([false,true,false],0,1),([true,true,false],1,0)],[([true,false],0,1),([true,true,true],0,3),([false,true,true],3,0),([false,false],1,0),([false,true,false],0,1),([true,true,false],1,0)]]),
  (2,5,[[([false,true,false],0,1),([true,true,false],1,0),([true,true,true],0,6),([false,true,true],6,0),([false,false],1,0),([true,false],0,1)],[([false,true,false],0,1),([true,true,false],1,5),([true,true,true],5,6),([false,true,true],6,0),([false,false],1,0),([true,false],0,1)],[([false,true,false],0,1),([true,true,false],1,0),([true,true,true],0,5),([false,true,true],5,0),([false,false],1,0),([true,false],0,1)],[([false,true,false],0,1),([true,true],2,1),([false,true,true],0,3),([false,false],7,0),([true,false],0,1)]])]
def many486528 : List Claim := [
  (1,2,[[([true,false,false],0,1),([true,true],2,5),([true,false,true],2,0),([false],2,1)],[([true],0,2),([false],2,1)]])]
def many486505 : List Claim := [
  (1,2,[[([true,false],0,1),([false],2,1)]]),
  (1,4,[[([true,false],0,2),([false],4,2)],[([true,false],0,2),([false,false,false],1,0),([false,true],0,5),([false,false,true],2,0)],[([true,false],0,2),([false,false,false],1,0),([false,true],0,3),([false,false,true],1,0)]])]
def many622457 : List Claim := [
  (0,3,[[([false],0,2),([true],2,1)]]),
  (3,5,[[([true,true],0,5),([false,true],5,0),([false,false],0,5),([true,false],5,1)]])]
def many807855 : List Claim := [
  (1,2,[[([true],0,5),([false],5,1)]])]
def many491030 : List Claim := [
  (0,5,[[([false],0,6),([true,false],3,1)],[([false,false,false],0,1),([false,true],2,1),([false,false,true],0,1),([true,false],3,1)],[([false,false,false],0,2),([false,true],4,1),([false,false,true],0,1),([true,false],3,1)],[([false,false,false],0,4),([false,true,false],4,1),([false,true,true],1,0),([false,false,true],0,1),([true,false],3,1)]]),
  (5,6,[[([true,false],1,0),([false],0,3)]])]
def many491059 : List Claim := [
  (0,5,[[([false],0,3),([true],3,2)]]),
  (5,6,[[([true],2,5),([false],5,3)]]),
  (0,6,[[([false,false],0,1),([true],2,5),([false,true],2,1)],[([false,false,false],0,7),([false,false,true],7,0),([true],2,5),([false,true],2,1)],[([false,false],0,1),([true,false],1,0),([true,true],0,4),([false,true],4,1)],[([false,false],0,2),([true,false],2,0),([true,true],0,4),([false,true],4,1)]])]
def many510082 : List Claim := [
  (0,3,[[([false],0,2),([true],2,1)],[([false,false,false],0,4),([false,true,false],4,0),([false,true,true],0,3),([false,false,true],3,0),([true],2,1)]]),
  (0,5,[[([false],0,4),([true,false,false],1,0),([true,true,false],0,2),([true,true,true],2,5),([true,false,true],5,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,true],0,7),([false,true],7,1),([false,false,true],0,5),([true,false,true],5,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,true],0,4),([false,true,false],2,3),([false,true,true],3,0),([false,false,true],0,3),([true,false,true],3,0)],[([false],0,4),([true,false,false],1,0),([true,true,false],0,1),([true,true,true],1,3),([true,false,true],3,0)],[([false],0,4),([true],4,2)],[([false],0,1),([true],1,2)]]),
  (3,5,[[([true,true],0,2),([false,true],2,1),([false,false],1,2),([true,false],2,1)],[([true,true],0,7),([false,true],7,1),([false,false],1,2),([true,false],2,1)],[([true,true],0,4),([false,true,false],2,3),([false,true,true],3,0),([false,false],1,2),([true,false],2,1)],[([true,true],0,4),([false,true,false],2,0),([false,true,true],0,5),([false,false,true],5,0),([false,false,false],0,1),([true,false],2,1)],[([true,true],0,4),([false,true,false],2,0),([false,true,true],0,3),([false,false,true],3,0),([false,false,false],0,1),([true,false],2,1)],[([true,true],0,1),([false,true,true],0,5),([false,true,false],5,1),([false,false,false],1,0),([false,false,true],0,3),([true,false],7,1)]])]
def many650512 : List Claim := [
  (0,3,[[([false],0,2),([true],2,1)],[([false],0,2),([true,false],1,5),([true,true],5,0)],[([false,false,false],0,3),([false,true,false],3,0),([false,true,true],0,3),([false,false,true],3,0),([true],2,1)],[([false,false,false],0,3),([false,true,false],3,0),([false,true,true],0,3),([false,false,true],3,0),([true,false],1,5),([true,true],5,0)]])]
def many487610 : List Claim := [
  (0,5,[[([false],0,1),([true],1,2)]])]
def many487612 : List Claim := [
  (0,5,[[([false],0,1),([true],1,2)],[([false],0,1),([true,true],0,5),([true,false],5,1)]])]
def many807799 : List Claim := [
  (0,5,[[([false],0,7),([true],7,2)],[([false,false],0,4),([false,true],4,0),([true],1,2)],[([false],0,1),([true],1,2)]]),
  (0,3,[[([false],0,7),([true],7,1)],[([false,false],0,4),([false,true,false],2,0),([false,true,true],0,2),([true,true,true],2,4),([true,false,true],4,0),([true,false,false],0,2),([true,true,false],2,0)],[([false],0,4),([true],4,1)]])]
def many487590 : List Claim := [
  (4,5,[[([false],2,0),([true,false],0,1)]]),
  (0,1,[[([false],0,2),([true,false],1,0)]]),
  (2,5,[[([false],1,0),([true,false],0,1)]])]
def many487433 : List Claim := [
  (0,1,[[([false],0,1),([true],1,0)]]),
  (0,2,[[([false,false],0,1),([true,false],1,0),([true,true],0,1),([false,true],1,0)]])]
def many762890 : List Claim := [
  (4,6,[[([false,false,true],0,1),([true,false,true],1,2),([true,false,false],2,1),([false,false,false],1,2),([false,true],4,1)],[([false,false,true],0,1),([true,false],3,2),([false,false,false],1,2),([false,true],4,1)]]),
  (0,1,[[([false],0,4),([true,false],2,0)]]),
  (1,6,[[([true,false],0,2),([false],4,3)]])]
def many484150 : List Claim := [
  (1,2,[[([true,false],0,4),([false,false,false],2,0),([false,false,true],0,2),([false,true],5,0)],[([true,false],0,1),([false],2,1)]])]
def many538467 : List Claim := [
  (0,2,[[([false,false],0,5),([true,false],5,4),([true,true],4,3),([false,true],3,0)],[([false,false],0,5),([true,false],5,4),([true,true,false],2,0),([true,true,true],0,2),([false,true],5,0)],[([false,false],0,3),([true,false],3,2),([true,true,false],1,0),([true,true,true],0,1),([false,true],3,0)],[([false,false],0,3),([true,false],3,2),([true,true],2,5),([false,true],5,0)],[([false,false,false],0,1),([false,false,true],1,2),([true,false],5,1),([true,true],1,3),([false,true],3,0)],[([false,false],0,3),([true,false,true],1,7),([true,false,false],7,2),([true,true],4,3),([false,true],3,0)],[([false,false,false],0,1),([false,false,true],1,2),([true,false,true],2,1),([true,false,false],1,2),([true,true],4,3),([false,true],3,0)]])]
def many482933 : List Claim := [
  (0,5,[[([false,false],0,2),([true,false,false],1,0),([true,true,false],0,4),([false,true,false],4,0),([false,true,true],0,3),([true,true,true],3,5),([true,false,true],5,0)],[([false,false],0,2),([true,false,false],1,0),([true,true,false],0,4),([false,true,false],4,5),([false,true,true],5,3),([true,true,true],3,5),([true,false,true],5,0)],[([false,false],0,2),([true,false,false],1,0),([true,true,false],0,4),([false,true,false],4,5),([false,true,true],5,0),([true,true,true],0,5),([true,false,true],5,0)],[([false,false],0,1),([false,true,true],0,3),([false,true,false],3,2),([true,true,false],2,0),([true,true,true],0,3),([true,false],7,1)],[([false,false],0,2),([false,true,false],1,0),([false,true,true],0,5),([true,true,true],5,0),([true,true,false],0,1),([true,false],2,1)],[([false,false],0,2),([false,true,false],1,0),([false,true,true],0,3),([true,true,true],3,0),([true,true,false],0,1),([true,false],2,1)],[([false,false],0,1),([false,true,true],0,5),([false,true,false],5,1),([true,true,false],1,0),([true,true,true],0,3),([true,false],7,1)],[([false],0,3),([true,true],1,2),([true,false],2,1)]]),
  (0,3,[[([false,false],0,2),([true,false,false],1,0),([true,false,true],0,5),([true,true,true],5,3),([false,true,true],3,0),([false,true,false],0,4),([true,true,false],4,0)],[([false,false],0,2),([true,false],2,1),([true,true,true],0,3),([false,true,true],3,0),([false,true,false],0,4),([true,true,false],4,0)],[([false,false],0,2),([true,false,false],1,0),([true,false,true],0,5),([true,true,true],5,3),([false,true,true],3,5),([false,true,false],5,4),([true,true,false],4,0)],[([false,false],0,2),([true,false],2,1),([true,true,true],0,5),([false,true,true],5,0),([false,true,false],0,4),([true,true,false],4,0)],[([false,false],0,1),([true,false],1,7),([true,true,true],3,0),([false,true,true],0,3),([false,true,false],3,2),([true,true,false],2,0)],[([false,false],0,2),([false,true,false],1,0),([false,true,true],0,5),([true,true,true],5,0),([true,false],1,2),([true,true,false],1,0)],[([false,false],0,2),([false,true,false],1,0),([false,true,true],0,3),([true,true,true],3,0),([true,false],1,2),([true,true,false],1,0)],[([false,false],0,1),([true,false],1,7),([true,true,true],3,0),([false,true,true],0,5),([false,true,false],5,1),([true,true,false],1,0)],[([false,false],0,1),([false,true],1,2),([true],5,1)]]),
  (3,5,[[([true,true,false],0,4),([true,false,false],4,0),([false,false],0,1),([false,true],1,7),([true,true,true],3,5),([true,false,true],5,0)],[([true,true,false],0,1),([false,true,false],1,0),([false,false],0,7),([false,true,true],3,0),([true,true,true],0,3),([true,false],7,1)],[([true,true,false],0,1),([true,false,false],1,0),([false,false],0,4),([false,true],4,1),([true,true,true],0,5),([true,false,true],5,0)],[([true,true,false],0,1),([true,false,false],1,0),([false],0,3),([true,true,true],0,3),([true,false,true],3,0)]])]
def many619600 : List Claim := [
  (1,2,[[([true,false],0,3),([false],6,1)]])]
def many538150 : List Claim := [
  (1,2,[[([true,false,false],0,1),([true,false,true],1,2),([false,false,true],2,1),([false,false,false],1,3),([false,true],6,0)],[([true,false],0,3),([false],6,1)]])]
def many482028 : List Claim := [
  (2,5,[[([false],1,0),([true],0,2)],[([false,true],0,7),([false,false],7,0),([true],0,2)],[([false,true,false],0,1),([false,true,true],1,0),([false,false],1,0),([true],0,2)],[([false,true],0,1),([false,false],1,0),([true],0,2)]]),
  (2,3,[[([false,true,false],0,1),([false,false,false],1,0),([false,false,true],0,1),([false,true,true],1,0),([true],3,1)],[([false],1,3),([true,true,true],0,5),([true,false,true],5,0),([true,false,false],0,4),([true,true,false],4,0)],[([false,true,false],0,4),([false,true,true],4,6),([true,true,true],6,5),([true,false,true],5,0),([false,false],1,0),([true,false,false],0,4),([true,true,false],4,0)],[([false],1,0),([true],0,1)],[([false],1,3),([true,true,true],0,3),([true,false,true],3,0),([true,false,false],0,1),([true,true,false],1,0)],[([false],1,3),([true,true,true],0,5),([true,false,true],5,0),([true,false,false],0,1),([true,true,false],1,0)]]),
  (0,2,[[([false,false],0,1),([true],2,3),([false,true],1,0)],[([false,false],0,1),([true,false],1,2),([true,true,false],1,5),([true,true,true],5,0),([false,true],1,0)],[([false,false],0,2),([true,false],2,1),([true,true],1,7),([false,true],7,0)],[([false,false],0,1),([true,false],1,2),([true,true,false],1,5),([true,true,true],5,6),([false,true,true],6,4),([false,true,false],4,0)],[([false,false],0,1),([true,false],1,2),([true,true],2,1),([false,true],1,0)],[([false,false],0,2),([true,false],2,1),([true,true],1,4),([false,true],4,0)],[([false,false],0,1),([true,false],1,4),([true,true],4,1),([false,true],1,0)]]),
  (0,1,[[([false],0,2),([true],2,0)],[([false],0,1),([true],1,0)]])]
def many482010 : List Claim := [
  (0,5,[[([false],0,4),([true,false],2,1)]])]
def many538109 : List Claim := [
  (0,3,[[([false],0,2),([true],2,1)]])]
def many492869 : List Claim := [
  (0,1,[[([false,false],0,2),([false,true],2,0),([true,true],0,2),([true,false],2,0)],[([false,false],0,1),([false,true],1,0),([true,true],0,1),([true,false],1,0)]])]
def many32620 : List Claim := [
  (1,2,[[([true,false],0,0),([false],0,1)]])]
def many538167 : List Claim := [
  (1,2,[[([true],0,5),([false],5,1)],[([true],0,3),([false],3,1)]])]
def many510065 : List Claim := [
  (0,5,[[([false],0,4),([true,false],2,1)]])]
def many754415 : List Claim := [
  (0,5,[[([false],0,4),([true,false],2,1)]])]
def many482370 : List Claim := [
  (0,6,[[([false],0,3)]])]
def many754432 : List Claim := [
  (3,5,[[([true,true],0,2),([false,true],2,1),([false,false],1,2),([true,false],2,1)]]),
  (5,6,[[([true,false,true],0,5),([false,false,true],5,2),([false,false,false],2,1),([true,false,false],1,0),([true,true],0,2),([false,true],2,1)]]),
  (0,5,[[([false],0,4),([true,false,false],1,0),([true,true,false],0,2),([true,true,true],2,5),([true,false,true],5,0)]])]
def many910 : List Claim := [
  (0,0,[[([false],0,0)]])]
def many619617 : List Claim := [
  (1,2,[[([true],0,6),([false],6,1)]])]
def many619615 : List Claim := [
  (1,2,[[([true],0,5),([false],5,1)]])]
def many622455 : List Claim := [
  (3,5,[[([true,true,false],0,3),([false,true],6,5),([false,false],5,0),([true,false],0,1)]])]
def many490515 : List Claim := [
  (0,6,[[([false],0,3)]])]
def many484169 : List Claim := [
  (0,2,[[([false,false],0,4),([true,false],4,0),([true,true],0,5),([false,true],5,0)],[([false,false],0,1),([true,false],1,5),([true,true],5,3),([false,true],3,0)],[([false,false],0,2),([true,false,false],1,2),([true,false,true],2,1),([true,true],3,5),([false,true],5,0)],[([false,false],0,1),([true,false],1,0),([true,true],0,3),([false,true],3,0)],[([false,false],0,1),([true,false],1,0),([true,true],0,5),([false,true],5,0)]]),
  (0,4,[[([false,false,false],0,2),([true,false],4,5),([true,true],5,0),([false,true],0,5),([false,false,true],2,0)],[([false,false,false],0,2),([false,true,false],2,0),([true],1,7),([false,true,true],1,2),([false,false,true],2,0)],[([false,false,false],0,2),([true,false],4,5),([true,true],5,6),([false,true,false],3,2),([false,true,true],2,4),([false,false,true],4,0)],[([false,false,false],0,1),([true,false],2,3),([true,true],3,0),([false,true],0,3),([false,false,true],1,0)],[([false,false,false],0,1),([true,false],2,3),([true,true,true],1,2),([true,true,false],2,0),([false,true],0,5),([false,false,true],2,0)],[([false,false,false],0,1),([true],4,1),([false,true],0,5),([false,false,true],2,0)],[([false,false,false],0,1),([true],4,1),([false,true],0,3),([false,false,true],1,0)]])]
def many807780 : List Claim := [
  (1,5,[[([true,false,false],0,2),([false,false,false],2,1),([false,true,false],1,3),([false,true,true],3,1),([false,false,true],1,2),([true,false,true],2,0)],[([true,false,false],0,2),([false,false,false],2,1),([false,true],2,5),([false,false,true],2,1),([true,false,true],1,0)],[([true,false,false],0,7),([false,false,false],7,1),([false,true],2,5),([false,false,true],2,1),([true,false,true],1,0)],[([true,false,false],0,1),([false,false,false],1,2),([false,true],4,3),([false,false,true],1,2),([true,false,true],2,0)]])]
def many510080 : List Claim := [
  (3,5,[[([true,true,false],0,1),([false,true],2,1),([false,false],1,2),([true,false],2,1)]]),
  (0,5,[[([false,false,false],0,1),([true,false,false],1,0),([true,true,false],0,1),([false,true],2,1),([false,false,true],0,5),([true,false,true],5,0)],[([false,false,false],0,1),([true,false,false],1,0),([true,true,false],0,1),([false,true],2,1),([false,false,true],0,3),([true,false,true],3,0)]])]
def many754430 : List Claim := [
  (3,5,[[([true,true,false],0,1),([false,true],2,1),([false,false],1,2),([true,false],2,1)]]),
  (5,6,[[([true,false,true],0,5),([false,false,true],5,2),([false,false,false],2,1),([true,false,false],1,0),([true,true,false],0,1),([false,true],2,1)]])]
def many753870 : List Claim := [
  (4,6,[[([false],2,3)]]),
  (0,4,[[([false],0,2)]])]
def many483869 : List Claim := [
  (1,2,[[([true],0,7),([false,true,true],1,2),([false,false],5,2),([false,true,false],1,0)],[([true],0,2),([false],2,1)]])]
def many807857 : List Claim := [
  (1,2,[[([true],0,5),([false],5,1)],[([true],0,3),([false],3,1)]])]
def many482178 : List Claim := [
  (1,2,[[([true,false],0,1),([true,true],1,2),([false],5,1)],[([true],0,3),([false],3,1)]])]
def many762917 : List Claim := [
  (1,7,[[([true,false],0,2),([false],4,5),([true,true],2,1)]])]
def many483275 : List Claim := [
  (2,4,[[([false],1,2)]])]
def many483790 : List Claim := [
  (1,2,[[([true,false],0,1),([false],2,1)]])]
def many510053 : List Claim := [
  (1,4,[[([true],0,3),([false],3,2)],[([true,false],0,2),([true,true],2,1),([false],3,2)],[([true,false],0,2),([true,true,false],1,5),([true,true,true],5,0),([false],3,2)],[([true],0,3),([false,true],1,2),([false,false],2,1)]])]

def many : Table := fun k =>
  (if k < 509520 then (if k < 483065 then (if k < 482028 then (if k < 481980 then (if k < 32621 then (if k < 911 then (if k < 910 then (if k == 1 then many1 else []) else (if k == 910 then many910 else [])) else (if k < 32620 then (if k == 911 then many911 else []) else (if k == 32620 then many32620 else []))) else (if k < 313480 then (if k < 313470 then (if k == 32621 then many32621 else []) else (if k == 313470 then many313470 else [])) else (if k < 313481 then (if k == 313480 then many313480 else []) else (if k == 313481 then many313481 else [])))) else (if k < 481999 then (if k < 481997 then (if k < 481995 then (if k == 481980 then many481980 else []) else (if k == 481995 then many481995 else [])) else (if k < 481998 then (if k == 481997 then many481997 else []) else (if k == 481998 then many481998 else []))) else (if k < 482025 then (if k < 482010 then (if k == 481999 then many481999 else []) else (if k == 482010 then many482010 else [])) else (if k < 482027 then (if k == 482025 then many482025 else []) else (if k == 482027 then many482027 else []))))) else (if k < 482355 then (if k < 482059 then (if k < 482055 then (if k < 482040 then (if k == 482028 then many482028 else []) else (if k == 482040 then many482040 else [])) else (if k < 482057 then (if k == 482055 then many482055 else []) else (if k == 482057 then many482057 else []))) else (if k < 482177 then (if k < 482175 then (if k == 482059 then many482059 else []) else (if k == 482175 then many482175 else [])) else (if k < 482178 then (if k == 482177 then many482177 else []) else (if k == 482178 then many482178 else [])))) else (if k < 482900 then (if k < 482370 then (if k < 482357 then (if k == 482355 then many482355 else []) else (if k == 482357 then many482357 else [])) else (if k < 482885 then (if k == 482370 then many482370 else []) else (if k == 482885 then many482885 else []))) else (if k < 482903 then (if k < 482902 then (if k == 482900 then many482900 else []) else (if k == 482902 then many482902 else [])) else (if k < 482933 then (if k == 482903 then many482903 else []) else (if k == 482933 then many482933 else [])))))) else (if k < 486525 then (if k < 483809 then (if k < 483275 then (if k < 483082 then (if k < 483080 then (if k == 483065 then many483065 else []) else (if k == 483080 then many483080 else [])) else (if k < 483083 then (if k == 483082 then many483082 else []) else (if k == 483083 then many483083 else []))) else (if k < 483805 then (if k < 483790 then (if k == 483275 then many483275 else []) else (if k == 483790 then many483790 else [])) else (if k < 483807 then (if k == 483805 then many483805 else []) else (if k == 483807 then many483807 else [])))) else (if k < 484167 then (if k < 484150 then (if k < 483869 then (if k == 483809 then many483809 else []) else (if k == 483869 then many483869 else [])) else (if k < 484165 then (if k == 484150 then many484150 else []) else (if k == 484165 then many484165 else []))) else (if k < 485990 then (if k < 484169 then (if k == 484167 then many484167 else []) else (if k == 484169 then many484169 else [])) else (if k < 486505 then (if k == 485990 then many485990 else []) else (if k == 486505 then many486505 else []))))) else (if k < 490515 then (if k < 487590 then (if k < 486528 then (if k < 486527 then (if k == 486525 then many486525 else []) else (if k == 486527 then many486527 else [])) else (if k < 487433 then (if k == 486528 then many486528 else []) else (if k == 487433 then many487433 else []))) else (if k < 487612 then (if k < 487610 then (if k == 487590 then many487590 else []) else (if k == 487610 then many487610 else [])) else (if k < 487613 then (if k == 487612 then many487612 else []) else (if k == 487613 then many487613 else [])))) else (if k < 491059 then (if k < 491055 then (if k < 491030 then (if k == 490515 then many490515 else []) else (if k == 491030 then many491030 else [])) else (if k < 491057 then (if k == 491055 then many491055 else []) else (if k == 491057 then many491057 else []))) else (if k < 493229 then (if k < 492869 then (if k == 491059 then many491059 else []) else (if k == 492869 then many492869 else [])) else (if k < 509175 then (if k == 493229 then many493229 else []) else (if k < 509177 then (if k == 509175 then many509175 else []) else (if k == 509177 then many509177 else [])))))))) else (if k < 644880 then (if k < 538107 then (if k < 510083 then (if k < 510053 then (if k < 510050 then (if k < 510035 then (if k == 509520 then many509520 else []) else (if k == 510035 then many510035 else [])) else (if k < 510052 then (if k == 510050 then many510050 else []) else (if k == 510052 then many510052 else []))) else (if k < 510080 then (if k < 510065 then (if k == 510053 then many510053 else []) else (if k == 510065 then many510065 else [])) else (if k < 510082 then (if k == 510080 then many510080 else []) else (if k == 510082 then many510082 else [])))) else (if k < 536355 then (if k < 514580 then (if k < 510232 then (if k == 510083 then many510083 else []) else (if k == 510232 then many510232 else [])) else (if k < 514582 then (if k == 514580 then many514580 else []) else (if k == 514582 then many514582 else []))) else (if k < 538090 then (if k < 536357 then (if k == 536355 then many536355 else []) else (if k == 536357 then many536357 else [])) else (if k < 538105 then (if k == 538090 then many538090 else []) else (if k == 538105 then many538105 else []))))) else (if k < 619600 then (if k < 538169 then (if k < 538150 then (if k < 538109 then (if k == 538107 then many538107 else []) else (if k == 538109 then many538109 else [])) else (if k < 538167 then (if k == 538150 then many538150 else []) else (if k == 538167 then many538167 else []))) else (if k < 547165 then (if k < 538467 then (if k == 538169 then many538169 else []) else (if k == 538467 then many538467 else [])) else (if k < 547167 then (if k == 547165 then many547165 else []) else (if k == 547167 then many547167 else [])))) else (if k < 622435 then (if k < 619617 then (if k < 619615 then (if k == 619600 then many619600 else []) else (if k == 619615 then many619615 else [])) else (if k < 619619 then (if k == 619617 then many619617 else []) else (if k == 619619 then many619619 else []))) else (if k < 622457 then (if k < 622455 then (if k == 622435 then many622435 else []) else (if k == 622455 then many622455 else [])) else (if k < 622458 then (if k == 622457 then many622457 else []) else (if k == 622458 then many622458 else [])))))) else (if k < 754432 then (if k < 649607 then (if k < 644925 then (if k < 644897 then (if k < 644895 then (if k == 644880 then many644880 else []) else (if k == 644895 then many644895 else [])) else (if k < 644898 then (if k == 644897 then many644897 else []) else (if k == 644898 then many644898 else []))) else (if k < 645077 then (if k < 644927 then (if k == 644925 then many644925 else []) else (if k == 644927 then many644927 else [])) else (if k < 649427 then (if k == 645077 then many645077 else []) else (if k == 649427 then many649427 else [])))) else (if k < 650513 then (if k < 650510 then (if k < 650490 then (if k == 649607 then many649607 else []) else (if k == 650490 then many650490 else [])) else (if k < 650512 then (if k == 650510 then many650510 else []) else (if k == 650512 then many650512 else []))) else (if k < 754415 then (if k < 753870 then (if k == 650513 then many650513 else []) else (if k == 753870 then many753870 else [])) else (if k < 754430 then (if k == 754415 then many754415 else []) else (if k == 754430 then many754430 else []))))) else (if k < 807799 then (if k < 762919 then (if k < 762890 then (if k < 754433 then (if k == 754432 then many754432 else []) else (if k == 754433 then many754433 else [])) else (if k < 762917 then (if k == 762890 then many762890 else []) else (if k == 762917 then many762917 else []))) else (if k < 807795 then (if k < 807780 then (if k == 762919 then many762919 else []) else (if k == 807780 then many807780 else [])) else (if k < 807797 then (if k == 807795 then many807795 else []) else (if k == 807797 then many807797 else [])))) else (if k < 816857 then (if k < 807857 then (if k < 807855 then (if k == 807799 then many807799 else []) else (if k == 807855 then many807855 else [])) else (if k < 808157 then (if k == 807857 then many807857 else []) else (if k == 808157 then many808157 else []))) else (if k < 819025 then (if k < 817217 then (if k == 816857 then many816857 else []) else (if k == 817217 then many817217 else [])) else (if k < 819027 then (if k == 819025 then many819025 else []) else (if k < 819029 then (if k == 819027 then many819027 else []) else (if k == 819029 then many819029 else [])))))))))

end Gray
