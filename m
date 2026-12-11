Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997959;
	b=S+xbjrAWxEN52W9qUvB5MhazUHpcuprGRmCG4iN/iUIYviORrE8RPAGJRfMF00WzrgYj
	 xR9dVrA3CjjN9G35zp0VuW5x+LZWfr1lBS6AZ0ybqBSzZZQ+sGbG+zHVrvtEVmiqWtvVe
	 5wZv6oe03cRV4qHC3/VPPlrzGiSHU0/w4D7ycKzFQ/lQr33hqZ3zYh69YP9nEoPaR7E51
	 0f2T/37Kwi7cofYDiJ1OL0AI3EJ8mBv/NzLiqs1TuOtXrXr89iFpQEVUqSWJeHJai+WMV
	 c9cANi1RidUWw3y2g3srMInBK4v3vIhPpzErvUFUp7Wq9aSMwlhp7ktEQ/r7ljaZhPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
	b=l9e1KLECboJqrlYsFO3xQvF9WmHsTCJjBbDLVanUrYZIJbx+a4wTsJ9amnz2vFvCZoUm
	 DQ5iSuD/Uvteh6muZ0XEtfqCm5NnCPcdqV2raH15KKDrTK+1UUcxAWAVKUrx++fYQjOop
	 PlzpSvito7+/g+tCOVObfFJIDLYOy9Mf9Xk3MLPqlMGPKpcpqSk8BkcL+yjnXiE3iZsxg
	 o1ZDJaxF14A9YWH+Tp2QUsRI5hY5/wGfOGjXI2BsfGFJNWpgcl0pCscQ8emVKjAJKdUVm
	 huqcfLNduXbOH5pHAbJUAFbjpRiNTeNPAQdAZ8tKK9/e//xnd4uRZASVBC7bra+8Bsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5685A606A68C
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5685A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pR773405954
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=; b=BiPNpW1y89dMGND1
	gU8v/aPDAh4r8ae5zWoB0+8Dc/bvC+nEld1x+I2/cleVv7ksNm5KpZeQ2bdxjE2Z
	l25RgVJ25ZIjvv5qXMO2oTttJ3IQF1S1vj9CT0qADTlSnLEO2q/kEc/c8LCc3198
	P+dbqYmMHvcWDR6pbTOOkxLLgl7ceQBtRkecMcHqCbefyiYa3CdnrV58C0d7hNjh
	boiUXiF5AmKKiSIo2pPG1zVycpMB6EpqYtQRLnN3ybscQCvG1rGTxHUe6y5WZ4zw
	wf48apiN2x6VVtuFh6CpL2O9OIxPyQmLrlAzEQBuCZmoIY+dqHHEU2eLqwP0MzZd
	l+MZnA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbasf4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:05:58 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0282786c5so59368e0c.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997958; x=1797602758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=bVSO+xnghMKNnWXLlhDfsbvKJG+lBEC9eHXyepoqNw3ueVKFEMJQ7/dk08lU6fGHEf
         ioO8FkIV/WVFZ8NIJaOQXjxyNoTIaH3lCrmbcAaODIjVLjHC3BtumvDjlMi1P+daWbQ5
         8VqWJnyIDVGbIqcfECm9XVeMPJMSFaJ9lcLeMYg/343nwy7XbFUeMLNwSRdBwwe831iL
         iCN65nNPOtAkrP5L+N9os5/C9rzWgdgi+Ezg2Po+9QIUIDCoHN0LrU/ThZOKPI9QbYZ8
         a7mCltwdCuUCeLgqTnVDqsDjJM2A11L5DTFC/SMBdVbaC3Hd9MnC/W9wflONUxIrx93N
         kCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997958; x=1797602758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=sB+054ygVgt2u+ArZR2rW5C1uGF0MidN8PvMvsxYLzZv7eSYDGKclrNynCD42fOxYo
         R9drRvII1BjnWET3cfvMg213br1bEvgP+E+MJFGSZ0qXF80nYEbgjB/pDwPY3Iwfcg+9
         j5Mq/emG5oCyh+PiM4YvYpxSUX8EO9E6MMh29e1NtDBfmgcQ/wUfd5F93ZE7FEPILmCl
         vSB+AVzuxOapM1lINaPw4yiWfjubSgFtetppWphXP3QnsL+63WMfi+aH5PkDG1xT0m1e
         1ZS5JTknlp04H5vTUnNpTL014nMtaOAwM2uGXOSxtUWtux/PpX6FVybzdXQ3BjuO0rxG
         WJhg==
X-Gm-Message-State: AB4q+uHt/NB4rz4ey4tG2lD7eLS9Lvh1orErTTFE4h3dS9iBHwo01izk
	R7FzxBXdEko8htecgqKDflmRZW5dIseC08GOfUKz0dzTrAXY0/9TApUwRPLyM4h3DK3MSzbbJ4m
	0u1jwGbdaAyz2DgcYwfeBoz/Tx34EOWvJmZlkgHJP7S4903r/tk/N98lXgzXHiEAn
X-Gm-Gg: AZFdTZdfX/nNCgpRXNXVk0ME5MChoLuxr1UX1FDul7d7ajOJ5g3b6jrK3oSTsH1vhkY
	ZFMuwdEmdsQE++vZCD/3I6hFnADoZmqOBQgy3QcXrVLerW+oYM6HAdV6/RC8QNu18Y+VjTxbUMY
	PRmfgToobOqNgHUzAjhSjurwmTzdq7f53HUTeqty3iXilq29hm2L8wEESMtT/aZKq+lP0bwVvNB
	klGu7A1DiDjfzuODTNEwgCOKsxwGEINTZfhNCJWDnfQgfhnQzHFEOJ+EwsK/j5Bn0sz1CFI0V4T
	lsfaa/PXNqCLUEsTAYepH0sLhsSAHeMBDYt1D6iGfFV7iNfXcZSkcfTFa3LVTXie8DZ5bTaGfmD
	ESSOPDL+BoBa5qMqbafxaT+PPQbPntQNBQQ+vcpEa8Opu/joslW0clBHSjcEoC72Fqci69rs=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760283e0c.5.1796997957655;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760231e0c.5.1796997957167;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09509d0sm83371066b.22.2026.12.11.06.05.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:05:56 -0800 (PST)
Message-ID: <e0c66fee-addb-417a-a2fc-7246d161ea26@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:05:53 +0100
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
Subject: Re: [PATCH v2 07/10] arm64: dts: qcom: sm8250-lg-timelm: enable
 SW43103 panel
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ZOyB1G4vNhvZ10CVemgzx_5LyeluA2nS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX11KwABC7P3CZ
 /wCiHUINEhbalgj9gAcwbvHNOBtLgKxrJb4m1lhmp+kv1fHpzcJEz85JDKm+GBbYQwMXDIMT9RG
 PMx7eQISvI8+VnCnfgbLVpunLlXubUa5YbFdOIPzpKJkxtI2B0RpOtxCScKMUK2KXjrI/u9/POV
 ZCkyFcS6dyBCka/7oUYl4LitSQWTh0pL0Lpt7WZL0ImEJFhCKIOwtN/uD8oz1SBjCBP7BfnQ63n
 fop+BxzVTYr47TXNRZSJ/wKkVGaIm8z59WJ7yRbz5qJBp1PZbFh0vSpeGL0rqKsp7UqhyvA8r9s
 cjU8FmcnbRcVcTrz7UCeiY13PfNcHdQbxjD6Exz6zlIdNYISgsQhgaNom1poiaydf4ujUyC3331
 jnmFz5M8cdvdKsEFEl8gGpweY2GKoBrkTZNyl061KPTepHS4tCOssrKYXQ+MNAfJh0VCvZfVmct
 NSqC05nk3zyQzKkvWsw==
X-Proofpoint-GUID: ZOyB1G4vNhvZ10CVemgzx_5LyeluA2nS
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c0346 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=WFEntY7N4bXrkElhsh4A:9 a=QEXdDO2ut3YA:10
 a=3e4dQu4VzkYA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXxFemy8dN22GY
 0CaG4FTlhOcm8NK8We323JM4c2odI/ZVPrrxBotb95lz5vl7pK5wqDVD6lZK/RaFOPtHWNDr3m8
 jEFcSkpyVapra4NDF3E3LBUa4Ub6C6w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable MDSS, DSI0, and its PHY. Attach the SW43103 panel with its power
> rails, enable and reset GPIOs, and four-lane DSI link.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
