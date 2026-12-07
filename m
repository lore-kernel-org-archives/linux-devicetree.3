Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796612661;
	b=VjY5NzaeIR4vAkNrGhn+qw05GaekXKWKZyx6yke3wQspQ8ExuMJhZ4EgceHuU7K15ib2
	 j5gEumEvxeOidpseRszul9si/1GcAThhbhek+NiW2PW3Pjlxo9kcGVyyXfp6BDF2OCeum
	 fcuUPqMPYXz+NDKbHUMBLYDj9p28qmcH/uaPXWU/MJvIwrs9UhaPP/PeHLcn9LykeYVy+
	 4ufHlHvlr/WmyjkxYc8qWLEEipzHVkHQdZxqqkQW75BAjgLKFzQgyM0LBEJj4Z+rwz9L8
	 bv5F5RBkaHmYhx/ePox6boHn7YQ6UJkWGWVxW/AntNcrfISYUEMhmZI87u+UD+RVqzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=;
	b=O8BymtpRVRGP8pZXWcBCUJKSuYNpZ0FWFaw/3agey8ccXUuVeX76Y+PeiKR24gNr0Ga7
	 hAhun+aKBxg2NzX22evvqaj3RS8RwXYDx3kQAkI4KEnT5vOo1UJEw1omrDWFGvMI7p3fl
	 ZYf1O2Gj/gviK9rJCQSwpJViYvbtyZIgveh86wOCmxRrbIwb4ubEAFLwz7jdVG2a44R82
	 tN187FvuTWvw31DoH38ubZsmaGBO512JEqIJgnABidt5dESCQX0wlM+e/i4jewjx2nR+U
	 2veMNe4LCzOMUBf/tojDa3jegIrl6KKnqjJmUUSd61mk6QKD9aslo9IZpuXNeNtEzmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJBeQkFT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VW0cRQUa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C5B606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 03:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJBeQkFT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VW0cRQUa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B707Q5q1960927
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 03:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=; b=OJBeQkFTfB3nqbim
	qY2rTBEcbRjBUVjg5eUK85pUCLq1yde39tK6j0fSl2EvHmw5wzXfIJfrPnyQoSQd
	WK9f1/Wl6cY02EFthI/NNRO+Y/8nKMTYhaCFVs9VQACj9xlJ/rph+iPBpFT372jS
	8tAnzVjyKZCpxOp037xMvvgXUdHlvBNeO71IzcDQzgLZGkJJmKbWMBi7ZesZ7iMF
	uuZg0DNivJWDnf8F5IuJHd26bkZpQoEl8VvVWC5x9q8CDgWUNN/+/4HVNxAgvFNM
	5/G0iNSrLOClaIs03kuDy2cIfvSdjgRiBVih2cPEqMfPm7b9dmhUVDT9sZnwkr1h
	VMmMsg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk5574n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:04:19 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dad09be07so2708087d50.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 19:04:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796612659; cv=none;
        d=google.com; s=arc-20260327;
        b=ZJK1Qpq2Oq7BJJWNAvd1AL/dXoiTcRGUWvgTkGmAvr/d9iMz/pRnq21j7c08U3cYb3
         ScyVmNI9qOitj8PHbTOEN2LB7pOzQVRmuDd4M0gqBoUgHvI1Tjpatlf8RssmwyOLSLRn
         6SsfZhT6K9fzIfQRuh1CunUtY5XT62QH4AczYavk92l26xBfH8eZlFW0a1GTBWxjHpNz
         RvJgOHmUudzE/84XY4kHYN8xypVvBbX2BiLUWLsufByNGUhZzpgSDVyQX9R3Ya8NXB0R
         O/trbvKbsziz/U7AchoYirwPU1dh7DVdy3e8bq55164klwo96WNt50vMt07/+dETkwzc
         /HIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=;
        fh=dbGv93DEphmJbSsPYI7lye2rWkHB8Rt1voeFDOWRogI=;
        b=a7khyf1ZcYNcnh4lRMOPhzDNdrppQzWHX54ufeFvfX+Qp5u+4dUW/cqV7VRFlyuChS
         sxuZC4lUfImCz62pf8vGJhP0NTbf764ov3xABTZ7Zd5Q9yow900YWW3TI/h4sg8hBpKb
         KF1BqEgnVKNX/etIK0El6HErJFCf72TqmNKb4Aw/PYIBVyAb0NEFy1PtbFZGfSN5VDa1
         fho1w+YjP1L1wMX+IsB6PxrzMp0NLuiz88Ack3j7gaCDnlRjaSmqbFef/GO93BAmFcnv
         Cr2suZYVziKMg6X+4FElnaM74RTJniFlIYFNw458EUXPEvAR1ncM2wTUcjvgvQtkoHiJ
         HhRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796612659; x=1797217459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=;
        b=VW0cRQUaJRlPJ095ynxY5w1R4T5MvLW8m3A7RQN6sIx9Q0h5G8EDLojz+v++EtUmPF
         eK4PoW/tvwrShwG5N2U3QB1n3hFrviLhdsIqE4OCeuVQuJjqJhdmTxDRtYFnkzP4KUQF
         YW8NshN4Ijs/YoPmAR2vOkPR3sZfXOhVPiKEEyr2oSy8n+JsoLDhupreJlW61q9RHwkk
         +JCtBw9UV6NZMjmNtCgwAPUjE/le4Mf/KpVt7s/cF/2M6f28zIcOsGo5JHaXp3lq7QXW
         idwpb5EH9XtpO0zH43fFJjOVNhJOVhw+c5egFBZrkMuobtOpwDE5p1TqdnlhHVstrMYr
         Q4IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612659; x=1797217459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=;
        b=gw8/IYHgOm7WTLqQo4YRgu15TTbSbRoB2rL5SvGumm3wHkK9krzBy+4CmYbsGwRt56
         KbyFZo5wMfDiSeIKuaZ+J7F3f30vHY6qEGrBFFVZGKvNgCd4IesmHYkACtClKFZrE1UZ
         Hx2Dkknfgq36OIdOm4rd+L6Sn0EQe7kEm3bGAXUnlM+945k9gqEb7br1jHZ4sGjH9AkY
         6GEZeSCuurGrBCJLO831ashvRKkkmukoAOjw6pvwAGIhM70/Xdq/tGl7jUsKA+uo2DuI
         hbeF2eM8q20XTNHbuLvnDm+n5Do6bf/tpe+Smi5pLMInrhudYgBXCv/a+EsntD2H0DVC
         tAlg==
X-Forwarded-Encrypted: i=1; AL+hErFMRaozkTW3xWCxiwNRBcT1AZVMOwTM+fsqxUqDhntY3kCVSJnYnAC7EwZ0qRlwVpX+Gg7oas93x5aE@vger.kernel.org
X-Gm-Message-State: AB4q+uHLl/TRLpq12TTigWVkcwVE+QxYojkFnHrtHbo7wjdVN7V9RlIq
	YaLQWFnQLstiqA8XCY3b/jbB64e5c8WnXMB3pNsbXLiH4+Byx+4U524alsCcLgSDudsJaX3hhpF
	OCqLPeL1kJhx+GGZQPcB2iQwQRIAKLdI4vIoWxGtsvg9jb0Hg9iuvNOEiWdo6WkCL40qZU7eEzu
	ukilhDXEErAl2xMi6FrF+l9XEkrNXEMokoVuQ4xJQ=
X-Gm-Gg: AZFdTZdmDN8S4MHEzVFzQ6CoyijreQ8LNRDMBJT14dzv2GPvNUDIUV5hqELi6Xe0K05
	UOfUGL9WUFJhedBeQMSVhlQ6xuUoeS1vne+GoQlPyKpnDxpDpec+ne91fe8Hg6KpoemsG5AWO/a
	snR9iA+WvJF6/ATIMsBRszXUDnvrGzkM6v/YiwAf/IlQ8xFMqvJDrdHVH0GA==
X-Received: by 2002:a05:690e:168d:b0:67d:bd3b:3b63 with SMTP id 956f58d0204a3-67f6ec69ddcmr5379688d50.30.1796612659117;
        Sun, 06 Dec 2026 19:04:19 -0800 (PST)
X-Received: by 2002:a05:690e:168d:b0:67d:bd3b:3b63 with SMTP id
 956f58d0204a3-67f6ec69ddcmr5379672d50.30.1796612658666; Sun, 06 Dec 2026
 19:04:18 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-4-13c12a99383f@oss.qualcomm.com>
 <455ce07b-e640-4b2b-a4ae-8701801d1148@kernel.org>
In-Reply-To: <455ce07b-e640-4b2b-a4ae-8701801d1148@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:04:06 +0800
X-Gm-Features: Aa3M54pNmhDWJ1d2LrXxT3O6250neePMF6uq9NHvZ7k6jR1X_PjNGu8lndKM4JE
Message-ID: <CAPTcHHRcKVb3AiZ7t26S97LdqmRxVWm2g=C=UVmECCbEF-=kqA@mail.gmail.com>
Subject: Re: [PATCH v5 4/5] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX0otoTn55ZTWN
 leI/BH52SvDXc09aupvliMFyptoQR9KObH+ZwIRM5XzsmmNb5CMuT6ZllGLsG+y2L/N39vNr2PD
 ThDoXtizIFmKEkHH/SQKQuO96ZzcsuQ=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b162234 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=Rujftm9LrHweBS1kcrIA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-GUID: -vsybGdA_hOberS0se38r8yWgc9IDBmt
X-Proofpoint-ORIG-GUID: -vsybGdA_hOberS0se38r8yWgc9IDBmt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfXzw2aPtaJhAgC
 rY8QCdv4DfsC1gFP3xTCbjNeQ4Ra506wVZ0hYTpp8TKlSRC4VussbaskyE+2zFW54CfStYqJsOn
 kBPPEolHJqdMB6BRwvcXbNdcmp24tI4KjCF5gvm/fKObvRoMZiQ/ILCmlspEHvCao6IfA/81k1s
 tL+I3DbpfRZk9G2JC0SR7c3KiTwzzumNVKofpOYeukB2U/Rw7upDc9aaEVUdixvRMLOebYPtF5T
 T1EFCpZpgHQsnprGTKkLEdGoqqZYKJ4YYnZVD9MaS8R87yLB5SH4v2Xx11Eu2Pa6WltnW6+sQTS
 8FcrXfHUgoGmL2+WeZ+88sQAYR7qVqSpik9U1pdSFJu3kw1u1/VMmp0TSaoidNsEdV328BkeRxh
 pb9rl/nNUMaLOxGLQwMdkyH5exJEeOUjqkj1DAp1IxddrRQjF4tC98kvXZoys9damLUWgivrZAY
 d5p38IpUVUuRssipoYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070006

On Sat, Dec 5, 2026 at 11:19=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On 04/12/2026 07:22, Hongmei Xu wrote:
> > Enable the Qualcomm eFuse Ethernet MAC address NVMEM layout driver for
> > arm64 builds.
> >
>
> Why?
>
>
> Best regards,
> Krzysztof

this commit messge is misleading, will change it properly. The aim is
to enable the newly added NVMEM_LAYOUT_QCOM_ETH_MAC driver.

Best Regards,
Hongmei Xu
