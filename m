Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585124;
	b=4zI6FutrQgK/Uk6j32J5XZRzLqBBEGiKbXzz3cxNZfSmgeFqiTKrOqhNSsjr1zsRhllL
	 13jWEQvDVjyDMLw2+92xc9lHUXgB20Qj5Iu3QyRibkAym/k6OfuIXIecAwvvsRfDn0l4h
	 dnmPB5Rz+B2cmkyLrmAALGeGNIlzMfdTn9xCKXqi85bjEXEQbAvqsObKpXQeS1sG2zYo7
	 VbnNGQt9JSbmQcalBhP0RoKOh2cPTcDF2ch4SKS7+qDx/v8ziSs2LYvusx2nL5vgk8bQI
	 Zd2JFivbywammYliVfg9eJoVdltCULwf7uKSWWkN0xzsKyVod/dUqfQyia3qsTCpPdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pT9uXfhldQJ5MsalqUJmLIIne1qZcnMCt+mAaM96zsA=;
	b=xtZg4xgd/et/hq7vtGad5wUO2h0ksUOG8O+HvZskqOq9zd4V+QtkDKw+MX7qc0N+Gwya
	 ZyyZ5lluAKo9XI0rdMHkQlZecfb4bZHom/6//xjq0TGLTXT8ldrNFcepePgPK41bjszp5
	 Kt24bCO/7G1Aif46oY09/48KGFekDmlB1pr+ny+xwjGZjbLdjwXAxp7MOdPfo8cQl/Ika
	 yTk/j8ZBE4rpTe94JghSdMdRpk9gTUae/c2aaEZMtRIhcdcYaZYSXL3PNbuMJ76KU3F8q
	 v30BXPZSl2XsNbNzICRlyDyjYu8r+aI6u1XHRzprvYeemC+AL4sw8lwxfIQjYe0lGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPSwoQFc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoiKrGWc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50C9606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPSwoQFc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoiKrGWc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNxi2637389
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:12:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pT9uXfhldQJ5MsalqUJmLIIn
	e1qZcnMCt+mAaM96zsA=; b=GPSwoQFcDff4cjYSqCwHSYwkCPZvemHHg38r4S+y
	mXs4ddDDdaqwEhpb9OOcJwbhJTbVfmE4sMh4fqDuGVy6w4cl8N8JpCwxCOZep2n4
	lHucy4787Zelta/Ey+VUGwSLSdselmUmiwrr/npO8XNXapUN5rx55aVzyptRamf1
	KKkYQQbS/zWC2wlAFyo+FjCy5cTBK1mObtblJCyKwH9SrLIHI5LXViFcg04MuBJk
	KJ5wpH3hrJO1jeS3Jf2MMcUqInk1kwe8EZz6zhYwxi8MmZSfIvYojJARNaQlw0zF
	he8QvHPefh50MbMhgyjtTxOYfVwsac/axuxXz8A/SoSWmg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882u76-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:12:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94cf0da7f56so409298785a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585122; x=1798189922; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pT9uXfhldQJ5MsalqUJmLIIne1qZcnMCt+mAaM96zsA=;
        b=hoiKrGWcJ9KEj4x6DFv6z1EtjnvJiWYCNtsHbypdcjWJ8oxAmSJWP/COrDIhIqvICV
         RK+wBSNwIaK6lUD113NTMX0RjiyVisj/db0rqDV9xKauir4KjXjQJ7PVI533WD3uuNLu
         828zdTXm4KK1ebX0kNor7qUUf5YuC+40/WWw0+P0vsajff8XJhP/SCVHf1GogjqViuys
         9o3idZoc84WsmHZPHzOxnpKMauAGbDzmbbuTLMstCAvONya0FwRdlvFtn8xsAk0DUIyZ
         bDlVXk/E6mBGH8Iymf6uGGo36hl1WHOwikm2eISztbtwpIp8QbINSO+YqDSC/ZnPUP/f
         v/Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585122; x=1798189922;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pT9uXfhldQJ5MsalqUJmLIIne1qZcnMCt+mAaM96zsA=;
        b=XcdD1B6SuwbCyUoIaHJU0+/6FmHJiVva27VFsoIv4nE3OGKkAB7n0Nsw/YLW6QMRRJ
         o5PLuAtbaW1wJLb3X6o8oApZFPwCX9/AMDqBB5cVL4mzFeDVzy3F6iUyxkDKQEqs9aDm
         nCXVWah5X+3QqXx8+1Tkc3uxPzolmWlXQ6g+dEsMK32+TXjhMQUw5Xo026ZUsokg4M1P
         NDO4M+1X2tx9v68WYYfhjIoi/4J9IkZ+pPV4HVkNAymRwTDc2MKsfI/8hYTnc2zFrnnd
         qK2GJO0jZiGTFP+oXm05Sy82eLtC/wZXnBZ3p90XYd5w1y1WLLS0YlDvqX1XPzedtssL
         X3Dg==
X-Forwarded-Encrypted: i=1; AL+hErF8EXgm4kFI/MNmlCK5VekD2LbGWR4TuJsDJ7RHmdoo9Q5g1ylals/uAOK4hzzh89hTKPsMIWHlYu6Z@vger.kernel.org
X-Gm-Message-State: AB4q+uHoQiuo/yXCHEPOSzjffJ4owjgC9b9CCRO/FDxWL9/X6SsnmKYM
	GpZZzdZJ3Vm74H2N+YvzpQSGGGVe9hSDS7Fy+RqJJUTUKYScUF9+Z6UfRwEF/WcsVQoaxZamTYW
	aVjsc1VNUjQsMkLdSgIHEt+5ycXT1m82/wYIlkiF7312iKGKCHksz68Xkz7Ano3yi
X-Gm-Gg: AZFdTZfhIKzQB01WkTFmWtL1WTa5X5beTXT8XoFoLfLnwefeKMHbgBN5fMIFtT0vzhg
	dpiBFVDqagc+25vv60mfRM08WIJnkEWaJsUPBoipZEHZ3myWKWgXCP7Sj0yEY1hzlASJugX7cKT
	e4p3HqteiHa1wOjwgkjJM2rigo8s6Nx/bTqKUu1++3BkPIdndMje239Ton/qZ3ABkqiAzrRTe3l
	CjdUFVFRU88nT0F/lYCuX8unSLYPXyHA346gCh12IKnpqWghddLNd0cd9EneCeyz+ZARQWmjN/f
	63EO+BodGwo5xdCyKyFeyRFq83S7TicepDcCyj391oKmSpSgmwV5M6DOG8SjbLMmLUckuoSB6ez
	s9X0hAacMXnFu5Ad7AuGo5AtdRXVjhkuyphtRWlFyVMLqWkfDkcm0nS8Zkd1YmHuQ95loWxlOey
	Q=
X-Received: by 2002:a05:620a:a410:20b0:94c:9738:ee21 with SMTP id af79cd13be357-9504e491bd8mr223971385a.72.1797585121869;
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
X-Received: by 2002:a05:620a:a410:20b0:94c:9738:ee21 with SMTP id af79cd13be357-9504e491bd8mr223968285a.72.1797585121227;
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm347420985e9.2.2026.12.18.01.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:00 -0800 (PST)
Date: Fri, 18 Dec 2026 11:11:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        map220v <map220v300@gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8550: add CPU cache sizes
Message-ID: <qrxizemmm47ympbyytmgd7zmc42vdxmex5vk7ghzkwlqwpivuh@qyfa52m5ardc>
References: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
 <20261217-sm8550-cache-v1-2-b658b4ce0dfa@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sm8550-cache-v1-2-b658b4ce0dfa@gmail.com>
X-Proofpoint-ORIG-GUID: FVJaTihMBzRQosasRqlz3LKA59Fv0U8k
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24f8e2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=2DO6t8iE4ZUdWTn9VEIA:9 a=CjuIK1q_8ugA:10 a=B-1tuI_2a6QA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX1k/37JUAAHeb
 Qb8wgd+iA0z9Q9nyLYaWjG2w2zyyHUg+W7OdeY9xciSZ66K31Ah0ZNyUcYQp9gx0GlEvsZa5KLO
 vNhrRHtbeVx6CMx6Q2gP4kC1//+BrOjCgrJ+crcdW/ShDyJ54OZq7izt7ywCmI/9TLiCTfKRYT2
 jxjeS8W90aqengz327VFxHxrOdsqwCuYrdnTav51SmpZBiJnSO9K4SqM7Cp+1X5b/PcTY7bWQzL
 l7V/pL8L3kpfmta46YW/PDkDSaI5pXsXkrVVI3Eo8OEr+5g7ssIrGBtD+gySfy82YeJEn3FotSt
 3HCHKmQFb655TpoXz/uRJEUjK+6Y16Iamy6zSgUTfVoAHCYyfnYiqCi5S/LLG44dNbqh98CyhJO
 VbvK1lniXdcVtUF06fOJOzCjlv5dTrq1iL7Y+anbKuWCELo90Q8dQ1nR3E/kONrs79ALLowNvGn
 cqMyju+uExTz9o6oajg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX+Vla2Cy6B99L
 NFK6G6n01swIKAmC8+LaX/kz+xmJSt0xM82PJOL4imvEQyk/oD0k3MKtEdlHG7AwC4GF6D6WMVK
 sJIZX9I871WkOjKud7S/gQ+tRqJtCbo=
X-Proofpoint-GUID: FVJaTihMBzRQosasRqlz3LKA59Fv0U8k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 26-12-17 23:13:57, Alexandre Hamamdjian wrote:
> Add the size, line size and number of sets of the L1, L2 and L3 caches.
> 
> Suggested-by: map220v <map220v300@gmail.com>

Full name needed here.
