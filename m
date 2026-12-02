Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228121;
	b=Ys6Gw4eznOTOIWvRc48JSlDQnZPQByag/OJbhkfnTvTQkhX2UUlB5ZsYhAqTJJI4tKIh
	 3DP/BQ+C0FS76J/eYGw60ck8m3ddEcjhz/TDPyad1UX2cMXwSi0gNEf+Hu6OTW+BV7aG+
	 Y5ZX1Kxc89L5TArDHh19AKLy24Rn2HnWXODxjlERAeh5xTnjAd/8zINirWK/9EGthCt2A
	 fL1mtda3D3osbKuYeaPNzxMamHkOqZRBRahbxSr/Enun0yPPLueblv9uauZM3cINE9dWp
	 iCf0E6KbamC1YWhbRDyMNXiOd+qJ1KQ1k/z+01nS2zInklBtq+gZmDgKHhhQZSF7YIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228121;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
	b=FBSRq/BRAmM896gENKzILFOLp0QMIKyi3lnWnBTj7rJWHOJd+M9N0lW6qzkhkH+PAsoN
	 4w+Q1IvWhGd+oMzMwj3GCeT2y6NPIw9J6ob6ZTVtxRCxQR93oCNQocM6/u/ah9e/4K9sO
	 X/GvYlj9NlYIYTAgJh9gFeLtaMc/uIWrPef0EKz3NX4c4g8dFmBAhzx1kj912/ka3ebYF
	 iFRGpbFZFsnArU9nVVpDPRazuxFA6zpbCr9MgazBKVUf4fFCohQ+HAX5+sLK1QWfbGDE2
	 C8nkRIHp1vhCef4cT6nHNTkjE8B3K98FW60qLauZCnE/2Mzlu+cEFgsqPlAtdRerG+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erp7SYeF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlEuwP2p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21AC606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B21AC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erp7SYeF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlEuwP2p
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FAXXg1807702
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 16:15:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=; b=erp7SYeFbxCzW06u
	6MNlOgxxZBOSLrRNvJYql6jhEdcjyuuYcaSh36Iw6TR3St1RVz5ZZEzvzVKHwE7v
	LlAjwoctKx+rgk/YyM4YFnOD1Lv/TsLEHtLDajwX2A0YSvKwxna3GnVl5ybM1otZ
	DD1n1g+tnfu7EcXQ3TIx1/LZ3bjmISorBGA7x9fZEAqMGK1khP8ZN3efylNcRV31
	tY2iWsaCsUy30krP3D60r+bmJNvQlyuNt6MBx4To8dLOlxKsREmbPAAc4//MPd/v
	n1i+JrsHFlzXM0kF43I3rw0G6yJLSqA0iRdrbE6SScBXkt134gCy0q7zwBkeMmFE
	WsuxJQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr7095y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:15:19 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c97957d83bso495470e0c.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228119; x=1796832919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
        b=QlEuwP2pmangarKhDP/pWz9PosPH2Tc/tZmdIZf8MZgmBe4ngnH7Htd7vNY414/aBc
         rWx6ZwTUNrn5/ocYIrnuEqpQEHPQe5K7Oyx1vvHQZ3BHG8S1xCqF/83E1hvbudFpMwcC
         2ydpi6J4+Tzf+JXIfPllQPw+Bl84xvflocs4r0oOwCMbpPIUMuZ/R26QHXfryEqFFEZb
         zwls6yJYl/ZdxQG/Xa+pVxUhJFNZ1tfO/ZfvkORlDHsDXoSuMpRrqJdhzDK6w1eEGuZv
         ifpUXavamUfj19pMZC42gx4ez3NvbD9AOyZtP5OTvBZY7qiSuZ+YeAXfmH1eZXjPatrm
         IT+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228119; x=1796832919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
        b=QE3SEe8YiQZCf27by5j78lpQaHAZTQhvSLugSLuQn4yKBfC+NHhgSKTl2TRwyWCz3q
         5+gCK+hiL0ebFaInhp4M3KYkxOPcL2/y+XwHGKewWpYOy3Jx4AymRIyaZdvpO3JXyDxD
         M0zBwyxES7WhARXi+kv6lK3uxLTb0VD8NvislajHXhVuiCzGCcmmgHXV0SiNa1c2hP7N
         8UWzpqxVcNDilhiU6GmJcu5WiQOr6xyyaSXtuaWr1t/+AzQ3/1mci6lEteaC8n4MR2cN
         ZGvwFGzZSXoriI1vQn6lEtdIJj1B/RwjxOGq4GhL1N7FJQluKzKCHiGoy6VdhSltY71H
         ro/w==
X-Forwarded-Encrypted: i=1; AL+hErHz27J60MuAtslZBQs+AbfTBfIdVnI9hchEuNgt8tC5yKDAVrS2Jzx+OpEKlS691d/D0A2k5W8IP3Z1@vger.kernel.org
X-Gm-Message-State: APuU4Z/YOIcV1l//JBf0otV60x3ks4LJCkfajqGv1HcYDOAxkvjXLeDu
	hq0Fcn+6mcALJq16zWsaO8jLUeeynn9gK4zl6DhXifh2ksY7DLCzSfEdoMnGAam5E1Vi8rfW7xw
	DrbNi9dTOSeye3Y2u9MCrY+EsDVJk3fYfOK6iORclBex8BB69rhm8V1NcWB/RNJ4E
X-Gm-Gg: AZFdTZezUMRpUEYzWjEYfwEEy/47D6i2cZm6d6cK6JJRuPDn3sNkH6Iq2VDdDu2M9pt
	IsWQcXA0ZnNOl/p8JmmXztp09WN6x9Cxvc8it4vi8LsWWu6lcEseJLQqb+48WdHumiS4Vu0u2n4
	W4dp7nHUDMcKW0QNywMRGB74sNJjkYSvvdo1N9DdNeji8ZHShSDwT271knBlE3dBJdtJNvM2w72
	M9ZyK7vA2ITQHki0wnbKcmRDb7kgbFB3FWSVQdYMMCw/MLZV8w+SG7QjMav4Pyj44/eONNEBj/Z
	shzbW5tynOsxRxv5yZfLKguryG09Yg1J4HPVjbULUXV0CFzn0TTwFNuWECBnYSlqhsYH2NxI54R
	0WeRastprB9FHAG/zG5TrPjUTbQp0yvT2QeIMcJKY+MTDppW/E8X2Ke+OTy3O+mP0glkKFg==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29709947e0c.1.1796228118705;
        Wed, 02 Dec 2026 08:15:18 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29709874e0c.1.1796228118277;
        Wed, 02 Dec 2026 08:15:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68887sm1391871466b.20.2026.12.02.08.15.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:15:17 -0800 (PST)
Message-ID: <28316948-3d48-4b81-9203-06518d9454e3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:15:15 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: lemans: Enable audio over
 DISPLAY-PORT dp0
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Kumar Anurag <kumar.singh@oss.qualcomm.com>
References: <20261026124151.1086275-1-karthik.s@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261026124151.1086275-1-karthik.s@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfX+2v0u4vbYb2x
 J7O/18g68rCKMBGegW4AHTuKxjqIqVP18hCOUryvFAu5Z0kbBwCO7P6btFY2EPmyPen21noBcSc
 WJHVVbRMry8S1RczdeG9svi+qXMqdXY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfXzn4rhJJ6ODUv
 oL+lzXjuljD0PpozUd3838cubgKhyb/pC7SKcWTe8f2BqBYpNK7YD8kWidBeWU7//9iFi0U7S8x
 iyz89Ury0P2P1M1V5iOe9a+WuWpZbBub/rJWPQnMf+3QIV688Yhvql1/rD3bfRklhwCgzbp4vl3
 RotKY1Zyj3fMTxN8JM2h+sTgsz0hgVaoo9xRxryV0S1rena5IQZPmVtNByuaJtlcEOjuMQo1EMt
 d/BV4jRECxiGlRL1aaKL9N0mD0b/uR9lYZvL3RLiCUT9z0TJ8/FGLamlvUUHu7m28cEpZRiOIhf
 VGfwdodZcw10Ew8tSoiRDhKQPAiTLqx86moSKy0a/R4UL8he/GTon47r8EKRR/T/HW1ZbVV4dlI
 mjtozfqMsZ9ory5snRjLjW/YCINbW0fDd7t7aso033ePJv65xpvM8LrkRpSAzeT8XDlGoy3IDTF
 ZYRt+hD4YVXkDaHlo8A==
X-Proofpoint-ORIG-GUID: CAC3HS_aj-n_Ljvm7nUQNseb6c6xV23J
X-Proofpoint-GUID: CAC3HS_aj-n_Ljvm7nUQNseb6c6xV23J
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b104417 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=wFFLIXNFJxrFBD_84vAA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020064

On 10/26/26 1:41 PM, Karthik S wrote:
> Add dailink for DISPLAY-PORT to enable audio functionality on edp0.

*e*DP0?

And why only port 0?

Konrad
