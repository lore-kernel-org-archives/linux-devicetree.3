Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916739;
	b=NlXaDP3+bLffS17ZXjA8ILWH4hCHSObQrHE43gaBKQ08ZWtctrn943hDe53OnJIA80sp
	 N5o3/XCJRLT4cLvRdqWfXjNe44cqzQbSO3CjWUovY/I10aZk85VWvoLjKU0KQ+64dVDXC
	 NyNM5e4DdPGXNnwNWyZsaEMHASAknyE3yQem9OwHgb5TYn7Q4dnx3V9kFCoZKdaSY5uSN
	 xS9BRfdEgZtJw8q+mUFoYRxBdgnTJbfVm/QCr/tAukW/RyEBr+aBfcEUwR2pq27mPZOBF
	 6WtRFUJE+KIhPGjWKudILk1a4MouVCpXESCsKLWUMLlTr834S5/fcBvQAzUp8fHVgxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
	b=GG2PMEgRLy8+EiI071vm9ehy4lYcJwKhrGXkDiMSqhwjkdRpJxS08TVdlHyTdSHYwdvA
	 k5k3NjMZc7L3fVj8tEsGnGZ/gCGkvleaN80EW2E1wJqhEeA4NBoJ/JDsx4uangs2TlhOK
	 REqSfDuH5vWcjVJg3nO6pMKSb0Qgn71M6E6Y6DNBLio9mKlM5zbpUNVizlvEcTa7X/BhR
	 KPEJ1SAAek3K2dgvcJEk06dflWVIcNkHkk7ODDZAMN1in3ILazrwjdAwlAZNl/rQkg+5r
	 Df8nRDdXwuFDK0PfCpjWyz9LegFi3I3uIfbJKuohVb6z05IOzkBKrmmWPXvAXeJH0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LowaEuSH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxTSCkCh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCDD606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCDD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LowaEuSH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxTSCkCh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAA6gpX2398154
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:32:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=; b=LowaEuSHgCiz8YkA
	vQ0Terp3erWAGqAQ2S8t4EJzTy+h3/RtJNUFS+VTwbzJT2oVH7EDjiMuG2Tez+CV
	1fei0bst0mPO5cI0TzVm07oMLvmJZnoz+CkAu5zLG+EHqiw9fyJwFKDNIF6PvA10
	8mW0qVjwzUbkosJZNMdfHq736zmvRItudyltDDK1yJLjBxv7/h9nxTVFK0jn1yPb
	7JpKIjblIoNU2HlyZ/M1wngq+pgrn8KJPYz9cuELsfk4xfG+hDW4JisY0j6z7/lC
	CRKHbpHr0AZYIvkO0GYOMM+UQABxf2xn3bch4k30QKHwga8ET3GlC4ePUsjZBhQN
	CbEY7Q==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2naduj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:32:17 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5727556319eso296641b6e.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916737; x=1797521537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
        b=WxTSCkCha6OJj+mZEHnlIeydL965ITXuskcyJk0qgTOAmClIYw9J8u3tyo9cJMykfJ
         i9vdCzLrmR2stuFq3etV44oV8xaM6kYYjLdkzwoj/bMXALKb+8NXfRCyMcJR653UJzrz
         h+m3oWZwhGUhol8fSCw7THFbjoRVpoQA9x+nv52ZtBSVelM9BdYu9lBOC5sZFJDNFbZX
         i5Yjfv6rjsBJh0WmssaLsJvsjcHwyKtKT/iOIIjslzkwsqmTrN/DNbp5TMgT+Ij1OPhQ
         8gXD3a9KCjFyieaz1CqxoPclBO/vLFciS4ERXgiGC+rwyLq5lJdnG/WSzTmx7jNdbJth
         rCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916737; x=1797521537;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
        b=S5Jtm6zPMp3qoYSc3bgDVBR+rbdxXaXwuZryQePgirlY0OWoFac/W2sucky9ndTeM2
         QGPz6F+pnuButsbF8lLXiF/nfgtVa64/E1tiwqVkm7o37z3Ez5ZLXPkkPgBw3x78Tw3L
         DPg5WlAd+4uyh6mopEHMXN6ugydtd3vh05zo6kk5SXv3OTgpiZkHyZM36XnQYYqpPUmP
         BlIoMZUpKmp9TEfGM9DaIeQoTtgJoIpdx32u3E/GLbTb5JhcNsLo7cnUZgxNBDNOnCCN
         s8yWWaPEVfVAQtLlgYTFmzYaSd8QEPLpdkwNxE31VHS/cJXPWwYvgW7+AuDVRk8fWsqh
         buZA==
X-Forwarded-Encrypted: i=1; AL+hErEFCqMyOUJP0n8jUuSVPtK+MYyN2DlXqKDZFmCUbLDqFwMIlFKlOJEOSnGzOBwZquieXoeiOgAXwPR3@vger.kernel.org
X-Gm-Message-State: APuU4Z8JNHEUcU2NSrn29ZWWw1V2JODYtBlO3dCAeW9Tqaf6Sfr4bJAa
	n91uHLpdj7j3nkn39p9CuRb4YyXm+0hd5nQ30nYcIolDq49PCWvMNTGRbxviyFhoTAJLFARk+A2
	2XM75a7rPCNz2WHmXM2XKcnfREwCYHSNHp/Lbqps+Q61uP09GlHBBXfP1Dc7oWmG2
X-Gm-Gg: AZFdTZfD7BtD3GUA7I1dx05oHjG+DmY0SCh1eA+gEng1qM/CG2QgrdVLABt4807eZaC
	YxWgNQ+tIKUvXd+niGNQ1UJTq0tbpq0yp+DH46O1Vn67DAQK3t31WeGqrLNizADMvxFmm8M6ZrJ
	9lcEnDZe6XccYtoQJkjhXUq/d8bmRqVwdkK6ArEt1cOgMfC1V+usHFfkAwwRKja+DUWUqTWGDBM
	wZqYAkSD1MJ9ntPVX1eiL2AbqvcRfsT7yLfBaioHQA2fO4AhSleGpTMVB7vs5LmudUL1163ydex
	OP+FEr1ckoGhLARut2FucAqqq88ys++jSfJYvBrskzYj6v5oJWVUhFUeRwmNNDKmBh1iZqOE7ym
	JfndiPKU+vZ6yeVkuutO9w8IrxP/xs8ro3hw3hiV44PRHRDXAgSSGgJcsKFktdTouZwlb7VA=
X-Received: by 2002:a05:6808:6711:b0:4f4:d7:b168 with SMTP id 5614622812f47-57f9e29bbb7mr6793604b6e.3.1796916736941;
        Thu, 10 Dec 2026 07:32:16 -0800 (PST)
X-Received: by 2002:a05:6808:6711:b0:4f4:d7:b168 with SMTP id 5614622812f47-57f9e29bbb7mr6793526b6e.3.1796916736267;
        Thu, 10 Dec 2026 07:32:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7b55bsm204631666b.66.2026.12.10.07.32.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:32:15 -0800 (PST)
Message-ID: <93ac4fe2-cd66-4c68-8c2a-a836d1ded616@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:12 +0100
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
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX3wVdBNP1NKmc
 F0bq6UixPg+doGMI5VzV39fetk8UqmsWjJ4+qkvbyRdZ1R60NdQRESdRxhcGdNGt6kYCXWfLPUC
 Ewq6AL5J6Eoh4iqN7myBavwahi+r7hXbp1cdFU8rZBSEn8Gnq7Djsbq+P+dNndge5sZzeQUl4VR
 sQCWmFUmyCAzJr+lbT7TT0QKIukNPQIRoSKeGF37QZcgK2p0ttmaoTsaTDIpv+lVw4P8ODWpFwA
 20tY8P6MnN9SM4mlFrQriid4SX8PoQvWXbPDEGUuUTX6W+yo//AnsymIIt4XPoSLrJSG3VBvtrA
 vW+FkNA1cHAFf4xiC0x91Kblgbb098rPt1TjuFbkeWptgOiHWgYCOyQJo4nc8MZOyuDHSAvb2VD
 aRVmbM758ykSHGV4u8LGF86HKJtXCiGV74OzVE5ctw6Qx2cFITmEBTSoUyT0PF5oNZKiA6ZJPiw
 YdFIvF35+H+ASdK/ctA==
X-Proofpoint-ORIG-GUID: WJhB0bEjJROMBoPCTORgZRORwddacDHt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX4Ty54W3yKOH7
 6L6lh1FbeoaPemrdpUMpLjekKvS9zX97e1fLSZG04BAhs7XYXQcyavTC13xJN/kRuDlT+MsHjcL
 5JIct/H9UQrtYW4Kg7ZV3UL8v4GgzKw=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ac601 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=tjjZncoPaqEnDxSCm50A:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-GUID: WJhB0bEjJROMBoPCTORgZRORwddacDHt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +&remoteproc_adsp {
> +	memory-region = <&adsp_mem>;
> +};

You don't need to rewrite this if you rewrite the node, the
phandles resolve anyway

Konrad
