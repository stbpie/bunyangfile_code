
/*분양계획삭제*/
SELECT p_bun.아파트코드, 
		p_bun.아파트유형구분, 
		p_bun.도시, 
		p_bun.구시군, 
		p_bun.읍면동, 
		p_bun.아파트명,
		p_bun.임대여부, 
		p_bun.초고층주상복합여부, 
		p_bun.총세대수, 
		p_bun.동수, 
		p_bun.총층, 
		p_bun.난방연료, 
		p_bun.난방방식코드, 
		p_bun.청약접수일1, 
		p_bun.청약접수일2, 
		p_bun.계약일1, 
		p_bun.분양일, 
		p_bun.공고, 
		p_bun.모집공고일, 
		p_bun.특징사항, 
		p_bun.건설사홈페이지, 
		p_sale.아파트코드, 
		p_bun.계약일2
FROM (p_bun LEFT JOIN 택지지구 ON p_bun.택지지구_순번=택지지구.순번) LEFT JOIN p_sale ON p_bun.아파트코드=p_sale.아파트코드
WHERE (
            ((p_bun.공고)="1") 
            AND  ((p_bun.계약일2)<="20250417") # 어느요일에 만들어도 그 주 목요일 날짜 입력후 실행
            AND ((p_sale.아파트코드) <> "")
          );

/*분양권넘김*/
SELECT p_bun.아파트코드, 
		p_bun.아파트유형구분, 
		p_bun.도시, 
		p_bun.구시군, 
		p_bun.읍면동, 
		p_bun.아파트명, 
		p_bun.임대여부, 
		p_bun.초고층주상복합여부, 
		p_bun.총세대수, 
		p_bun.동수, 
		p_bun.총층, 
		p_bun.난방연료, 
		p_bun.난방방식코드, 
		p_bun.청약접수일1, 
		p_bun.청약접수일2, 
		p_bun.계약일1, 
		p_bun.분양일, 
		p_bun.공고, 
		p_bun.모집공고일, 
		p_bun.특징사항, 
		p_bun.건설사홈페이지, 
		p_bun.당첨자발표장소, 
		p_sale.아파트코드
FROM (p_bun LEFT JOIN 택지지구 ON p_bun.택지지구_순번 = 택지지구.순번) LEFT JOIN p_sale ON p_bun.아파트코드 = p_sale.아파트코드
WHERE (
    ((p_bun.계약일1)<="20250424") #차주 목요일로 날짜 맞추고 실행
    AND ((p_bun.계약일1)<>"") 
    AND ((p_bun.공고)="1") 
    AND ((p_sale.아파트코드) Is Null)
    and  p_bun.아파트코드 not in  (select p_bun.아파트코드 from p_bun  where p_bun.아파트명 like "%사전청약%") ##삭제하는 이유는?
   
  
   )
ORDER BY p_bun.아파트유형구분, p_bun.아파트코드;


/*입주넘김 */
SELECT 
		p_sale.후분양단지, 
		p_sale.아파트코드, 
		p_sale.아파트유형구분, 
		p_sale.아파트명, 
		p_sale.도시, 
		p_sale.구시군, 
		p_sale.읍면동, 
		p_sale.번지, 	
		p_sale.총세대수, 
		0,
		p_sale.건설회사연락처, 	
		p_sale.중개업소명, 
		NULL,
		p_sale.중개업소코드, 
		p_sale.사업형태, 
		p_sale.건설회사, 		
		p_sale.문의전화번호, 	
		p_sale.주상복합, 
		p_sale.입주예정일
FROM p_sale
WHERE (
             (p_sale.입주예정일)<="20250424" #차주 목요일 입력, 매월 마지막주에는 그 달의 마지막 날을 입력 20250331
      And (p_sale.입주예정일) not in ("202504","") # 그 달의 연월 입력, 마지막 주에는 연월 입력하지 않고 공란)
)
ORDER BY p_sale.입주예정일, p_sale.아파트코드;


/*
SELECT p_sale.아파트코드, 
		p_sale.후분양단지, 
		p_sale.건설회사, 
		p_sale.아파트유형구분, 
		p_sale.건설회사연락처, 
		p_sale.도시, 
		p_sale.구시군, 
		p_sale.읍면동, 
		p_sale.아파트명, 
		p_sale.총세대수, 
		p_sale.중개업소명, 
		p_sale.문의전화번호, 
		p_sale.중개업소코드, 
		p_sale.사업형태, 
		p_sale.건설회사, 
		p_sale.문의전화번호, 
		p_sale.주상복합, 
		p_sale.번지, 
		p_sale.입주예정일
FROM p_sale
WHERE (
             (p_sale.입주예정일)<="20250331" #차주 목요일 입력, 매월 마지막주에는 그 달의 마지막 날을 입력 
      And (p_sale.입주예정일) not in ("") # 그 달의 연월 입력, 마지막 주에는 연월 입력하지 않고 공란)
)
ORDER BY p_sale.입주예정일, p_sale.아파트코드;








/*전매제한 - 월초 작업 첫째주 수요일 */ #김민경, 백은주, 진선미님
use moduintra;
SELECT CONCAT(p_salesub.아파트코드, p_salesub.평형, p_salesub.평형타입) AS Expr4, 
		p_sale.아파트유형구분, 
		p_sale.아파트코드, 
		p_sale.도시, 
		p_sale.구시군, 
		p_sale.읍면동, 
		p_sale.아파트명, 
		p_sale.총세대수, 
		p_sale.사업형태, 
		p_salesub.평형, 
		p_salesub.평형타입, 
		p_salesub.거래가능시점, 
		p_salesub.전매기간, 
		p_salesub.전매제한, 
		p_salesub.매물등록제한여부, 
		p_salesub.임대평형, 
		p_sale.신도시구분, 
		p_sale.임대여부, 
		p_sale.분양일, 
		p_sale.입주예정일
FROM p_sale LEFT JOIN p_salesub ON p_sale.아파트코드 = p_salesub.아파트코드
WHERE (((p_salesub.거래가능시점)<="20250731") #리스트를 만드는 해당월을 제외한 이후 3개월까지 (ex:. 1월에 리스트를 만들면 20250431 입력)
     And ((p_salesub.거래가능시점)<>"")) 
     And (((p_salesub.전매제한)="1") Or ((p_salesub.매물등록제한여부)="1"))
ORDER BY CONCAT(p_salesub.아파트코드, p_salesub.평형, p_salesub.평형타입);



# 분양권 넘김 > 아파트유형코드 3,4 ->해당건 복사해서(컬럼 어디까지> ) > 분양단지처리 시트 추가





