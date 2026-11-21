public class ListUtils {
	
    public List<Object> removeListFromList(List<Object> sourceList, List<Object> listToRemove){
        
        if(listToRemove == null || sourceList == null || sourceList.isEmpty() || listToRemove.isEmpty()){
            return sourceList;
        }
        
        for(Object element: listToRemove){
            if(element != null){
                if(sourceList.contains(element)){
                sourceList.remove(sourceList.indexOf(element));
            }
            }
         
        }
        return sourceList;
    }
}