Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735510;
	b=p3JJ0kvWTqpRowfjHMvJkGg/+PS6MlIAfR2lHPKfMGM6vZ8chpss/F9NWGKV8EV1ig7+
	 lQ4IKTnDMyODs/gH/gMfv8X17gpUG8rEz3qf5WdYNfPgWxLOCuYz900qGGJ27VkB/Adgg
	 z+1TvRLGvO6d/lZ7HnmaLUcBs0sbEtRX9OrB9Embel8L+6Eh3RFbRkb6wODIw2qN426Dd
	 Oh51X2PlUecgL9x96lO6mzcx3peF1IHrkkqYA2RFpjOC3d/adVdvt1Z5wT0W1QOAaEH5H
	 G+5UhUsb5lyMqcdA5LHAy5tNk95MOXOaOoduYdNFmznDd0k6QdNrcxK53Iq7bQ2XgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
	b=TBP0aMQrnSSBNKoJ/3gJOcIrKSJXEs4HKo/6IKgJXLm4wEPpIJUdbZa/0wwTep7uTl6j
	 ewYIg2CB9Usq/XVb9DuKcltL4sHxqC2cNPVJwjxEWhUNV/dQrniSei4Bk/VTgxkGDMBsi
	 NsO4BMhk+5sXkpKD1ppVEmHhlBBFNzis2BDqg+30Qk+/QY3u1bCK/tuXeXAdCV0p/qAei
	 +JfUuerYv6K1PoZgTapw4lbXPs8ATBZn1NuBd7P8skQVq6L2mT9ZLaZITn5Hs2ViPuc7d
	 Q6xtXvsYBjldaSS1RymGk5B5rT9CjEh+icvwbr6mloArMK9scSW0nwlojighZ5rg6UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erMjUFnk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2SLDIuq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2958606A33A
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2958606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erMjUFnk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2SLDIuq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBmDG228908
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:11:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nxV7G+Ns12aMa9kpfclH43pP
	rHV4pEpu9Xhj8gYEWAk=; b=erMjUFnktK5AVFKV/Qd3AIxeBS+vGS2VMKx9rs9v
	SaJWIcv5e+X8NqL/X6d7DgyofgHJ4VIM7H2bo46P+zZbEuqasrLiDtIomeRiHVCV
	rniRZzfjm8m9rBwqcLWodbNO+Mb+Gd1iBclU+2jSYmONe/giDn4FWJM7GIbR23I8
	RAPGUIZTyGm3zLqkz3lA5J5IaU+dwX6ZbRYxLLtVpoRVo9XK/jvv7M8jxiWE5Tx6
	BL8MCVGSVOs6uYd2HMHqzn2p3mIHJBNhREwVn9THNeNrfIMSEePn2216o/+fzHlP
	GX2/ZUqKI43VHnCaWUtcIAoVVZVxvtRYl1my1J5WEgK3Aw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3bqjf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:11:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a759abf35so823646585a.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735508; x=1797340308; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
        b=X2SLDIuqHV/cjAzPYtycMexLzqRxURswHQ9i1A1J80AlsydhCzbbtWudxSCT4F7lbR
         xvZtWkwTuQX95P70FUgxdjMVa9L+mnvFleJueCAPIwF0ftLmrl+MYOAgmFwQLmk8CUqS
         Pb9gJx2F5uAFPRz4jo0mLdu9+ZfxokGlhzgQQ4k46EH9VB7h6hRR9m/MPEkvXOsWNeGX
         ZQkikasFXtTFRiBD+rhKrVPRFV+4WzQ+DISCUiPMZKD+RBQ7wOfnjeFfWPuv8rHtV90J
         hXvU6Y/YDwvEdgVJgqJ57px+w1PmOFVghtDRYLR1g7GxxGtO9vmPy90dKg4Mxl2Dg83t
         BtZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735508; x=1797340308;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
        b=PPc057Er7hW2tqFf+Dgjj2aG+qEzOAWGa6bUjwsFv28vglQl9R/5S1ZN0f0Kcm1Tww
         8MnMAX/l4sBz5gramf4l3wSD3u1jGBsvuFZdFptXQtChtup2w0xRfJtkGOlV2nkWPRXl
         /y8tRbMbAaTs4V94zVrGlE7hvHQGrxBQMFM6XN/O2ux9nofw+Zhm1lVlFWdMJafSgaMS
         AeO/jcdZXZMlq3s1yz+5KtvAtQ37NfnSRJLDeSVmvp0+bCWH1cOsIVc/qfaQ7pPbLgiV
         yhRXxtmBDbem0QU2ONI54YFrJ6YAwkptMX2MXt330Gru1PVV46HHEG/a2IFdyWvyf2OM
         xGLw==
X-Forwarded-Encrypted: i=1; AL+hErFac4sbc8h19aq4ErbPGsPefzH6hiW0VeDTXUC2JUdE88UWhvgKYCRoIKoDVYIFo5z3j3tBl1/PAaeI@vger.kernel.org
X-Gm-Message-State: APuU4Z/ruwPbxABBHVGeggXGxCvUos7J/ZSwmpeqGyHTztpoSwu2Cx6J
	kGZzE8eDS7D6dLR+tsQvX/SYeX7jqDmj5A7rdGufH2Rye5l6CQT2kyZipdN2FyBMFUQkTUo/eJv
	UcUzTqevGAeTIo25Krn4EI21IKCToLr7MTvrnq+dhIk4LckMfaipoehzoHrMjh2MC
X-Gm-Gg: AZFdTZdUj/nTmJ5Ub4noXq2tX2KUv2vCd0HGuf5LDbxQqUOOO+pixtXKKinwhtseNTK
	QGdzAOBYES11bnwaW9bAV2RwRRKaVQPT/9BOCnGVcP7RMqYHFwjY6VScQQeavlY+a/oEv8El46v
	LFQyJGUGLJzpfaU3uGqmmdJ54MYo6onDyjYiL+RHMzUFzeLxdE34mmnwUaU3W0hEqj2z57b/OAx
	7e3VQZ3vWVj4Pk8V6CndLt5Pvn9BhnA4DeB1/4odvM09ke6lqCj5p7WwuGq6u4rr2STtGR48Cfd
	Lv0xmdvQqO2fOtiXbdlHlbePo3vZZZ5oXsq5A6LJ26YNhK1T+BdKxX8h2dbrqb7qU9y1h/QELg2
	+n0niwQCcAI1cUpOHBynlQQf+J2rhHlte7K2g4M4h/BjhDn7anwu1MwlK1348
X-Received: by 2002:a05:620a:410e:b0:93f:1d5:9973 with SMTP id af79cd13be357-94a82f44f0bmr2011676585a.73.1796735505931;
        Tue, 08 Dec 2026 05:11:45 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:93f:1d5:9973 with SMTP id af79cd13be357-94a82f44f0bmr2011665185a.73.1796735505021;
        Tue, 08 Dec 2026 05:11:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e62asm165454066b.28.2026.12.08.05.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:44 -0800 (PST)
Date: Tue, 8 Dec 2026 15:11:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 02/11] soc: qcom: socinfo: Add SM8845 SoC ID
Message-ID: <gtqdrhz3zbggfaalyjzz6gnc4uwapjfrxo744y4sktx3ia6q6k@i5flxafshanj>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-2-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-2-144801dfad7f@yahoo.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXyBgxae0BQ4wU
 d4GDntLhPyA8Is3rmalAcczxIARrgxWtM4qZPi5bOloNL8IvTwDFPUTVsQuz82MDNvj94hvApKH
 Z36JR7bKJvhlvwYZ7sqhlI/GtcxiUuxphVtl3X32X83sqQ9Az7ecLggw1pdpi5dxNUwM0/De0jv
 YzHwlil0NHjLVmjVePhMt6ospL5CnW1GWghu/8xRRNJ3f7QpMoSwJ0jvXDcUHW52QOA2k8goINl
 zqi2pLjGHVDIfifMYXLyICxvobYC/zpFjOW7mbK/peCXsmegICC1CM2SHoSA0tc0Z5dx6Wa4ocO
 +a/6ZhmRUUXTGHV+STJRJUE6oD9i8mF8zXBvgn3iQ3pLH6k6BNwsdmmejXxnsznqtbRAtiYduuP
 RbZ5k/NRUr55NuZFG6pIVNVSH7g4tlHajt7+mzhw0ETIZxV2hQ4att79Q7ZRZkSu5h9CQV9/Ug2
 mHP7DAl9n/57vl5g51A==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b180214 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=SZTqETPh-NpWm6PcUCMA:9 a=CjuIK1q_8ugA:10
 a=jFuz_R-ZVVgA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: fB85Y7lyRNe0jVJEeVcKM19Wif_v-Py4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXxRCd/AwbTyAr
 IytUCwsKzIv7RyRxzvuL9zhB1Whv8VQqK0JHGOi/4chqpBemMnsFL0L6m0rNmUt6cAFgI+Rd7dz
 /o/hYTDnV6UH8hTiXoSalsJkYb5u93g=
X-Proofpoint-GUID: fB85Y7lyRNe0jVJEeVcKM19Wif_v-Py4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:22, Venkat Yadlapati wrote:
> Add the SoC ID for SM8845, a variant of SM8850 (Kaanapali).
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
