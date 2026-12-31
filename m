Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720819;
	b=wSwhoMwir5B9HwytX8CCg6BGwnxucmkdrUqKPkJXihPnWJE5/pSZr4Q+Mep+OzTgfHqS
	 JTlU0gzCfi6el9gGRr4zdk4zlYjOzbCAwjgjHveS61xZCqbTkINBXVx0jipfBxl3Yp41q
	 BhxECQdZGVtYEnb2/pHV+DAn+Q80cpmfRVJqjcR09jIGNNnhxYFT+stZtmbXQwyO/KRhb
	 C+M5TCKF5n33O75t264MxaqxJuFordvcZ8qbojCc8zPTeez7N+81rBo29qyB6SNrOzky9
	 T9vTYuuBxRs6yBMoG6JRxMWuj7MGBpbfhM9ES7QTAlvkH1huKLIGuCrwFsFOF2KZxxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
	b=G1BhxSmcfaRadxRtdFCB3Ue257wt1+fSiixLKMK6oTSc2ANGcYhqUpBSyYlUY5v0MU49
	 wKPJjawq323aC10XrPp9BxHD8uNsFBgDSyWg9+122r1l9Q/lHdpNm3HmXQtf4K7t4s2gZ
	 1CqZNh0dfrwzNo6TW0sKE6kELfYwG/cfKs3KfKWYOB7Ck/v1EpMMXP7Lx4wAXU7pNmbjC
	 ov1x+rKruygo7d0qDGy331wIUjqfCin+ZHhxWJjNCYgJBDc4UpBoqmiTPnL1JA4+FVEBb
	 s4+T49Uyokg7FfFBE49acbJiZwlt5ppwNxsQIU1SXIrytgkVuXGpnhoNlV34WnWKKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTL24Z+t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jP9WsA/p";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3086606A687
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3086606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTL24Z+t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jP9WsA/p
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVBWmfu3561685
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:40:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=; b=YTL24Z+tJI00h/A1
	14dAzKgEf7QwuALB0y+oHAw6MkJDeyUYIa5AQpoXVOetqDvwO2LxIp3m65q6jmUu
	EuI727dZvrbCygIuIc2QPYSqx7X7xRp1sFC0PiWVsxvnpWAyEhdQkU168ymR79M3
	n63RXsZZ3DYmmEvXkPj6qOiXF/lYaOT1nH+lqbOaWD4s0HPav+NVnTsiyFtTkerp
	ze6oDsSO45jjF1dnWUoqDzTPHQkN7potoMI+inniPzHLk4iLEzm7mDfe2AHyi0ac
	n3hiJ6uyQkbxK+2BaTt6lm/F8Efs/lXChiEhJPi7HszaxXZHDTqEgXOd8Gv7BgK1
	tNXR6g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp97844x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:40:17 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce4049e7ab8so7539989a12.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720817; x=1799325617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
        b=jP9WsA/pc7zmuKEdnQsnwpZd7pBhReXFxUm+bwVobGgh4E9tjza7+6HpV+lKjmAUiz
         Eb//Ega0ECq6QBHeHEREfTKdRbMymx5bAzduZRSLjulTAu3CCrSAHSxSYBVrlWn2xESV
         IetDyJrplV6dROCmZILxp8NFNnhbI9uKdO9NtTzaMkzqjs9N1ZQvkp/hG8o9itXHiWlL
         7ntXpSYYBehC0yMX4dilBy6OTiDtZpYQDbNSzVosK6eJpbg6R6zxUcupCH3Mkb3X0BRO
         rBTJgIFln/cPEm7ust+CJ0zCup4keMogRbdrZsoMJPL6WazqRM9FwbURVf7V0HEEffNN
         IN4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720817; x=1799325617;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
        b=DzyZJnzXNHYaUJ2wKp50aYPCorzpX+ChVGGrLwPa757lkSsa0+rnuZOgtoOfC1cYPM
         TO+1bSd7MyfEfq/wX0NMxZbMs/Ke868lmeUbAJAnzmhQcMILxXLO0rrsUmuPdYC/1Cjb
         L70SB7ZDalo6xJ8V3ae0AQnTkPiEXm5+k9j5w9m1dLGVFboCduRpAzDUzyJ/mD1iUSgk
         +yo7PQdJ24xjbZxQfufRhPUg0nxYi51fi8OLjiKMZfWEJrgnvM53mmtodaW+FPSCKs0l
         8ZaIaQjrypToae7TfZ1jsHqqqpNzizeowQW/dkYrTclR889JcwdwfDXg7te3N1bVFg6a
         7rbA==
X-Gm-Message-State: AB4q+uEmsT8QDdzwfIKF5dvdBZbPFmlH+AHesKPbAlOpntvXpEwtjnYu
	0U29QJJTF3TpEbHNDIQH/JXAV2toVHLVcG8u/oDbNcSrVmUES1WlO2P1+v4zczJj2YEyQZAzJX2
	2Q1uOkHDAGeQo4ZLxzujcWXKnPOMhze/6ykCuEKJgSzcBzyNsEZt+9xk+dE7v55oJ
X-Gm-Gg: AZFdTZc6HKlFAGq0kIpbgQX5jcwTketZseP4h++fdhw7KCLGn2/lgYYJkt9kuSmd/AA
	nOu4zuQImYuN73SKZPcKT5aZ19ePGSzrdIDa5YY7dKSoHI/jHSGXn409sJdrmyk4E19qCuiocir
	VuPKKRKDQBadedwk/FAb1AP8zhg7OTL+TK7r2LYXKLAjkXotqKp/yss28UtPDtnW75flgb+zoTW
	2AI0B1qCTTJjd+x4/CeatRYIRPcowOEQLXxNwdwJSM7oJd/GM8DM928eHfHPuaIItHSWe4OCgbt
	3b6KfNG3tnjoebq/m8Ps+o+THor5R8upTeRAmRRx2SbgECiytk6IOrgHOb8d3IVcuEsBLKCD1J7
	6WMBleDp7pUp5EydtMR4WQ/9z0nwSUctlqm6G3nigZEyw7MGfBKNlPvYBXHYrcZqp9tmDAsz2Kh
	7ueVlxg0D9Dp45nc9pY2bwa64vJGsNDYSKT2Hc3nEj1Op4qzX8Dfkgw5dXItYkwTXROoy+qQ==
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr23392980a91.43.1798720816591;
        Thu, 31 Dec 2026 04:40:16 -0800 (PST)
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr23392960a91.43.1798720815955;
        Thu, 31 Dec 2026 04:40:15 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm58170726a91.14.2026.12.31.04.40.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:40:15 -0800 (PST)
Message-ID: <dd093fbc-f307-484d-aded-93d0997c9d52@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:09:54 +0530
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
 <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MCBTYWx0ZWRfX3yjr9/EoNibs
 TX8Yy1SjtNQ/FJCzvVWXQhPDCQaoxM5WLQ+wtmkOhB94u6AO92iJOjcNpeLltgYPuKw9wxq1qeY
 XTIV5bkM5FTauKTus6ta8akDZFgKsn8=
X-Proofpoint-GUID: g4jcJ29sjyNi8cZeB96oPSonZOKl-Iwr
X-Authority-Analysis: v=2.4 cv=ZZ6IpcVA c=1 sm=1 tr=0 ts=6b364d31 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=P-IC7800AAAA:8 a=h44Fa-ZMq6ln_qMONWQA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: g4jcJ29sjyNi8cZeB96oPSonZOKl-Iwr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MCBTYWx0ZWRfX3xlAF2Wc1bbB
 yaS6ZmTH4TSMVxBPqu3x2Xe63gAuiZU22VcEKbZkcRlskXnTeNp59pcay5/crU1niSRswXIfbWJ
 NiM5LVk/wc4YsrdrqsUFm9n4GAaJREyrKBiccCwYJTFXQHVZvw4lw0tmblS4SjI87nKafosRc7b
 txyCJnBjtULb7octCAwkOy7fNxUl+hN1Zv/Nv2CwwKEFfjMIBzw9yriurJLTcRyI/zaVQNGTWHa
 5yhiQ/5QZPRkSyAFDYjMo/GdDmAdndom58jRMVyDIj2r7MkpgSMFCaSn9fq8lEdUv/KSNyXyjPx
 v88Y/JCXvOLxhMsJs1umrWeFHykcVk3jd4OLQFrgBCWHdCq/ZpMdVD+tq6Lmb/Crz3GJu1Nd7yV
 OeLCjzZ6z33hpWD/0TSl4SnUIzR0sHwObxhL62rT3QOn8SC1k2tYD7jPXoNneIvqcs2QU3qwoB1
 9y70juC/Xc50m4pIOPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 suspectscore=0
 malwarescore=0 spamscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310050



On 12/31/2026 3:58 PM, Krzysztof Kozlowski wrote:
> A nit, subject: drop second/last, redundant "bindings". The
> "dt-bindings" prefix is already stating that these are bindings.
> See also:
> https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23
> 
> This looks like a syscon, so why this can't go to standard syscon
> bindings?
> 
> But OTOH doorbell sounds like mailbox, not syscon.
> 

Thanks for the review.

Agreed, this is a one-bit-per-channel doorbell register,
same as the existing qcom,sdm845-apss-shared mailbox
family (qcom,apcs-kpss-global.yaml), not a generic syscon.

Best regards,
Ram Sargar

