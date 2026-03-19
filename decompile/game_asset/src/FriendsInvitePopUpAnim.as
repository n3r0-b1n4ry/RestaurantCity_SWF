package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1775")]
   public dynamic class FriendsInvitePopUpAnim extends MovieClip
   {
      
      public var mc_content:FriendsInvitePopUp;
      
      public function FriendsInvitePopUpAnim()
      {
         super();
         addFrameScript(8,frame9);
      }
      
      internal function frame9() : *
      {
         stop();
      }
   }
}

