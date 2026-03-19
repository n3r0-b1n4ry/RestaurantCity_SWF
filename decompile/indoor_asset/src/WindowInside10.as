package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol209")]
   public dynamic class WindowInside10 extends MovieClip
   {
      
      public var wall:Boolean;
      
      public function WindowInside10()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         wall = true;
      }
   }
}

