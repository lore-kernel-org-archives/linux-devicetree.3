Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249608;
	b=wZ7UYY2jqZK/HMkKAPctLZ0jPlhO262c41ROawvZU46P65r71gMza5HTDgxi1xhPEBTh
	 NrqyCs1mCo9HEXqPeyL1pciCsLt18ZQZFboF25OILh3VxEhr8p+4AVSgCPL92DDDYuG5k
	 UfBB46Clti8K9wuqgPZhExA/3PsAdj9IHXzUbUb77LcxEs3cJdmmhVcjPr74h0jickQJn
	 Fnv7TLqKidFBeResQfgTigeCKtkz5SNBzXw2+3rwz1fPnGz1uWrQL5hlRjaL12IkXZagr
	 bXTa8Nl5YQuuqYaJGhEUjJp6ruHZYQn58BdfbRP0gkmW7BVtlCh4gcbmcY7JQC8evdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2ggYnY3fI1xUn04dq+KPPkfBoAjKl2//b987DxxGJl8=;
	b=MXDFbf6R+cSPzsNjS5fJO5ijyCobQr8qopBg8Q4fJpwZPFnc45pqtuR5LzertLUCPq8i
	 7GFBv9Q1ccbm+XDXhOdBhyU2RcFo5K83MVksB5DhdqdlZmwjbQn14Itf/c0kl8Fa1IZPv
	 NVyM5ZDajF+cDMwzNoSiACuHQrZYXvDnKNMSoaKsa7h0IttkKeFlb8/GSeg+XsO4dwE53
	 d16jTmQ/yzoyysk+b5WgVmGHPaOjYH8chD+iV+IQFVbIX/iANrIhIQgH9th6/PoEA5wsQ
	 xSnyafw1bqME8aYFjlSPuJSd19+GsQfFA+t0B7/oq5dejOvn2t3tIXcmFja3fDdVd+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHS+1iFW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QC7ItcZv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B1B606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B1B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHS+1iFW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QC7ItcZv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHm492785422
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:59:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2ggYnY3fI1xUn04dq+KPPkfBoAjKl2//b987DxxGJl8=; b=aHS+1iFWQIeKG5vK
	3Gpa6rEcsbJzdGvEjJf8nOl9oLDlqhdwxDzdmpxaFmHT8xTJruId36yipkPbMo7j
	n2oltV+6Wn+Z9gAPiWimTauyEqY734WuqWwM35gD5JM8lRvnhtA8EXXFqrHvP8KF
	80QC/zqp58Uongdw+Ow4H6YEW9x41sex+Kn3dqG9oxDp3z4ZCNLGTggeE1CKFFAS
	2bPSnZYRPNGLYvNmvY085mgC4PZNaVEhRYeYORarWfN2PhKyTgUmexLXkQFuNC3u
	V4xtCTooZGBkIBIxjfgdM7NfAjraZr30T+WpsjJYXU3il05giotcgFz/W1x1VXey
	MWfVgw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gscpr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:59:54 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso6010931cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249594; x=1797854394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ggYnY3fI1xUn04dq+KPPkfBoAjKl2//b987DxxGJl8=;
        b=QC7ItcZvPoEdEE/GXIcTB0mMnz4uR+o7+dC56AsVUWuNB4zlV6/pNyMQ9g6Pn4p5Tu
         TwIIwfz144njuexUG1fFidcbP+MB+HGTmwJpgduZUwb6wjhJfTYSiEOlRtGM2MKqYlpT
         GSrlp7NmwHhJQAxTJvGnOfynb3Qt0/KkJ/7b1NA52ukeHwpN6yF0QCiPiknuGtFaIZBv
         HkDkeVrlP+f+VcH1rdNiENGeOotmaQibBM4X+xGgC7bX9LoMpmea/3SMhrz2E/X5xhAf
         P81+2yOBSrtRC4UmGHc1wo4SqZR6uMYVCwERdluZdnZRcb/9ezG3HqOowGGSZ9Dlobjn
         31LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249594; x=1797854394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ggYnY3fI1xUn04dq+KPPkfBoAjKl2//b987DxxGJl8=;
        b=h0pEq7leTucRY/lDdSaalZH6d5jNxN7+WDsQz3Z8IwP7LSCNIiO3yt/4AWsDKiOzEG
         1PL/dzpRrzhdBOI7COKyQoHuOpa5GtcFSuxIdu4yd4CU5Mxk0aHXoW8kykWSe6eckdAD
         f+G+t3x0DQJ2lk9LkP7pPuGCmwmoBHaLsJL9VnR2szkYjiT7tsG9ERyTDD57yRHJzBPZ
         LsgiGoxIJS7imnpsG+CQzjGdj9dobPitYgiGAe3F60Whg+eANP6NnsN7xoCiJmiGmHSF
         c0LgBNRtRoabqvgKu/ABXTR7sKRvY18T0NsjZ6S7W72uklsRFY6YdQCB6B9h5N4gG0wH
         DJFA==
X-Forwarded-Encrypted: i=1; AL+hErEJEuGzpSPXWiuQ1pfpx4Mrr+w3/MUaTjd3U/LSrPMVnMbcF9EZfNvnT+WhUH57MkPupta2+F7bxW7W@vger.kernel.org
X-Gm-Message-State: APuU4Z9DCtR3njkbZ519IqLGxKtr+LLR4ByJ5jy5FLRBOvJt1FkgXGrO
	tEmFhisjXRBZlafGnFXwF7+EEdWmFDNI3+DQmsKw8AFuPVjtxJSV3cy419hyfZAzobkkZxLIEV1
	CsTHlfFnf1eXA/uAR0Jp6ZaZ2DQnyLn2CjQVNLlB67qa+g/9MTioaaCdM/2Dml5N/
X-Gm-Gg: AZFdTZdUG7xxEOEoFQq7ZdIgWgFvRk780BeDMeWdOKJjxP3Znjmj+KmKwzVEHd0ZKW5
	zyTbrpUYV/DibPo3R7ywRc0wMantFOnznkdebjhkLNteb25QCKFpdOVtN0bZBCqT0gV2oA5MTOr
	ON5v2OgA/MKmx8eUz8ouW9CO74ShScf/rADPPsmS1Ee24B9G8dTbuwx7ISYSriSrPbRsIzdFo7a
	XvR4IJKkCaIEe0VNw7Pun9aMVLyYAyv0JFCkGCP9FhyfhSNCeKlWCt8ZqlEp430Wu1k4CSFlvSD
	d4orRJ8iVuf/v1LYeqbfgg4dixqJbOziz0t7pD3KzKxcZJ4Kdezu/+rSU9rw6gNWl/K03Az0XDm
	qqIBWIY7b2G7SdhuajL/9RKO0gTLoDVknP6cp//A2m/IVWN7Gj66prF5JEl82meDZD6dB8+0=
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr163575761cf.1.1797249594320;
        Mon, 14 Dec 2026 03:59:54 -0800 (PST)
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr163575341cf.1.1797249593744;
        Mon, 14 Dec 2026 03:59:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d46sm166108466b.38.2026.12.14.03.59.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:59:53 -0800 (PST)
Message-ID: <7237fbff-3972-4ad4-974e-2ec4352c0d92@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:59:51 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm7225: Add Samsung Galaxy Tab
 S7 FE LTE
To: vishal.bala.nps@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261111-master-v2-0-5eb864e9f38d@gmail.com>
 <20261111-master-v2-2-5eb864e9f38d@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-master-v2-2-5eb864e9f38d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX+mpcmb4JWuI+
 u0+mAzaClIcSg4EtIHor5mkutUlszT6x0u/sH6qv8AMtnMwq1e1tZSmBDkeUF2igzdYskFKmwaK
 lJU0lytceRJD9yXPhvngKU9CS8VMvdw4E+gorC3Wuw8/lIUUcuKkeclDF/Wb1wK2Vwxb67f2dcG
 wRogLwXwD1BLUzbwnamZdm31N10AMaBpVrSfq/+Zat7mDXlkPBh47YhCo5dCLjd3Nm6z1K/UhMO
 xR1so+D8Jp1jt8wF1hkj0pWAs1J02RZ8bD1z7SS+jaHcKqpt4CnQVmmyv7YxCKy1jhaR7IKikDD
 2t4qdmuGLIPoLPskdjnjJtu75Af668yqoLQBr+LxQns81yTWAZwMDBQ/AoEYOkYQ1Ei9RP3TPdx
 vls3SJ2cw3eBUt87oHQb1Woll4VF6B1VjoGm2VgWZUJmpCOFUfdFM8aIlDyGXRBK/NEbwvtPoNg
 Hi2wpxTbdVkr85D5KRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX277dSGmtr81h
 feYsqAGyK3GvuwQpYTCkYlL8f60rqwZjDNgt6pI2kMmBIG+eOcBJL4+YtjGQH/0LZ1U1A/07kHi
 I6KH2Y8cfRhGTq283kYshSQAjboSCdg=
X-Proofpoint-ORIG-GUID: xKrdHOrUTBte-RrA235GBIPeNPMQcfMk
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fda3a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=olj97xSJsK5LR0VvwXwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: xKrdHOrUTBte-RrA235GBIPeNPMQcfMk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140047

On 11/11/26 1:24 PM, Vishal Balasubramanian via B4 Relay wrote:
> From: Vishal Balasubramanian <vishal.bala.nps@gmail.com>
> 
> Adds initial support for the Samsung Galaxy Tab S7 FE LTE (SM-T735),
> a tablet based on the Qualcomm Snapdragon 750G (SM7225) SoC.

[...]


> +&usb_1_dwc3 {
> +	maximum-speed = "super-speed";
> +	dr_mode = "otg";
> +};

You shouldn't need either of these properties, please try
removing them and see if there's any regressions

Konrad
