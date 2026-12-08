Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726430;
	b=zsXcEzkNl8PoZ5ltHa6QK7jMkATUa49jn109ggX0QIjFaAnWovfPWgXpWJ/1ZXJK2gg1
	 QW7S3Y6QHe6o2g0VDo/XOK6tJ2JnLk6v+9Y3ETHTO00KJFRB0buoTTi8nzfemSwX/DM6c
	 xyerDAEF7m9doYg4tZcxupsCo3Eb20sGqeSTwHQuN4SRbN9Erd/wYNKmljLoVyPmf2L2x
	 +ojOtVMLikik9Z84XRsDczZ1LUHeXqLRlzitMd/B/nwTELh1wVqE7SpmqLafEfU0XITM+
	 5oy635v1Za/yY/ilSJg+4DG6I4tihf2et6owonRqETrb4KUHpNrz3iiSSqZoCin4qkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/QtM5lNp2IMw1QFJhpo8wvEBaXINQMGquDg5VG8NLP4=;
	b=ncH1LBbbgxSY7+f3fgObIphThftrN3jZHw9ruXA6y7dIy5FPj2P32ngsSNoyCb3wp40+
	 iZ0XbgDdqa5eoIQsE7QuUmD2ZOC0sCgGFwJgf+9kOLysIqm4KVH2NsxRqBzv/+HfklT+g
	 vpMHG+xIqfTMt8CUuT0NYERcr1bc9z1W7KHgt+CRct3NMP+HGAv8PUCn9tpWZDobWh9i2
	 8Qto1RTs0KK0peWQ+sIvVhb20wVK3vpXTdmr+GfbYhVG7sYZDjAH1Z/MU1H/i2HdZAody
	 UJdI2g3lMVfcF7MhUdw6k37LAs0tG/4huAc8Rfnmv/ruQBrggf3AUSNaYNusCx1hxMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkJ2G6gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g/tfRmul";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49396606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49396606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkJ2G6gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/tfRmul
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AKTh11189265
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:40:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/QtM5lNp2IMw1QFJhpo8wvEB
	aXINQMGquDg5VG8NLP4=; b=OkJ2G6gkZvJs6ckhXJ4u3v7oTO+jQtapwB5N7WXA
	KLWsEjbgtxd1HrHNDw0R44/2dOJsHNeqbve5tw27DJv+6vqcz8gO7opCUjUQ5m/U
	I9DkHnFtOMUS8ghK110usFvl1r6+6r8V7A5Sfwd6lkZiUjuG8QIZITZtlYHuQipS
	mWDBZ+bsB2P0VOrSkEkkui1SnfuvFpuqmZi1FysV3iiYVeRae0SFp3OqzD6m3UMG
	CJOL2HqP18mi24kTDJWQot+A5OYtBg68U/uEsrmo6NZo6YfsP6XLBVtfGjT6879B
	ayaVcgaIqfH8+oNGn6/yGxlAVeyKSLzFzQba5iZ6jFLc5w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea973q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:40:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so491329685a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726428; x=1797331228; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QtM5lNp2IMw1QFJhpo8wvEBaXINQMGquDg5VG8NLP4=;
        b=g/tfRmulaGw2sOdi1iVTxqs9Qkwo7vzXstBkM+3Jjq0GErz/aHeLypm6SGiArDk35v
         hoXxQzM3bjLiRzddU1Oq1yKtLQeFmDw5SF5N+de/V4rOQpcd5XkElQ4qW2qfE2tNu6ht
         XKWrUzZG9vz2DwKjL99jcwcJ0eWIRmzeBvn5D0SNDcch7MIWBNJvCSmrEdfu+OVt9Bhg
         h28zadc4qrWBD7M+Uq1yRpYOxEilNZrnBhqjHlWfXA6c5WbHQEgjmrU5bF/YLjYF10wx
         4LOK1+70NExmoo0EK1RrTqloXq8xq+I0DwQPj7L4WtG+KmdRAzTqUQSCBdmAREXuZ+S/
         FKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726428; x=1797331228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QtM5lNp2IMw1QFJhpo8wvEBaXINQMGquDg5VG8NLP4=;
        b=JfIckEOb/cxe6W7/WUf/ENEhLk+NU7UWiLB0XC1OrXIUGnZPgUILRZUOAEi0bEGasD
         WbdRTLH3rgWqUy6VR4foTKatdJ5bFjt45OhuoGBShM6De2CZDoLgccNwa1bWCbpHgOb6
         QR9XGSvYsO4o9KXaAnv1MD4KkgqoNcn33B6XLhgxxbVmgGN9YEJSIrSUU0CnNqH80KKW
         kWtoyisdHefdnEMbQG15lCgdOpmxiaadNu8ly8IFtTRTeAjkk8xxq3rvXzBLENshbrug
         /wdKqW4PMNKtgWrpjgweI7vxEnqiUZVb2OK4ytz6vEzNmgv71PFzB8nRdTaYxuLcMvtv
         5h2A==
X-Forwarded-Encrypted: i=1; AL+hErHJNNcCM6WZLNukE7W7nIEr8BWVXbYoo2A+//XEa9PK/UBxHt0kzNQHEg6AvVQknhpRBMmyCYmUj3JW@vger.kernel.org
X-Gm-Message-State: APuU4Z+JkzDJ122vUF068r1rXaI0ktFf/PiHbBCfH2MYf3yzHDHKM3h8
	p5LMhZMV/eFG6/LVApec6ZKq1jpJi/SGWgwpRQIarQo1T6A18dFiLZbdKQvNZvEXwgCVpuPnvF6
	uv7UPAxp9s0kM206Ydamt9HyZMF70H+M8Kid6xI+hcJoQ62wWW/zjiKnV/SG7zrmJ
X-Gm-Gg: AZFdTZfnZjej5tyMzG5lHEWMFIPTXhMG0xvkdoVbZ/x7ZJUFo1eVGtY4FfVATN3jJ6J
	//ArQTGQmpUw8nOemXHewrY9N5sig1UeyKhRJv02yiNuzd2IvgAhCov/ETaNf4BWcni8icVV6iY
	B/q0K5zNcOvE1MRUBNZYgv6ioxabuM1VRg8HlkpCnsnCYEoJaVXZZ5qkko6x2Ni0qdm33oSY6cx
	vZJPTpTpdanYRA4c3fDl/eTVvbnYFKvWxMgh1PpUbtRGIAcLxx/bBeAOLJ9Bto44i2zOmQQoHXv
	Xnx7xBF7G9BJwHFuRv+YHJIuC4YOkJHdgxIopOAOxoVJLQIwl9o3tG+us/UspiQqLDrye7MuvI4
	kDW2/Bl56zvaPcIuDOSwqjljSf8C4U+i/bsBupqohPCV5iFaMU++Y/1IaOlSl
X-Received: by 2002:a05:620a:130b:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-94a82688872mr1890417385a.12.1796726428327;
        Tue, 08 Dec 2026 02:40:28 -0800 (PST)
X-Received: by 2002:a05:620a:130b:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-94a82688872mr1890415485a.12.1796726427707;
        Tue, 08 Dec 2026 02:40:27 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm61609405e9.8.2026.12.08.02.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:40:26 -0800 (PST)
Date: Tue, 8 Dec 2026 12:40:25 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 1/3] arm64: dts: qcom: pm8550b: add USB VBUS regulator
 and Type-C nodes
Message-ID: <l32jglccihvtaezqeunf6mnmrpxg4h2oh5hz7pzgywp3tieby5@kjcshavc5smq>
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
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
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX9yy6w9U01M+P
 lzmiDjh50G2FUp84o1BONuPg46Y4SlUAaPUM+ow1AQe5ag4mQhfV9atcII6XOHMfbwwVUcKHnPO
 8hDWgN6Ui+FIDSLIIAvk/aUl2/0yaWG5KC6k1SSYBrPk/btwfAXgyMtqjxX2s9MJxVurJiU7ogs
 9v79gVqaD0U7f1bw0Om6tFWAoImK8xWCF91uVHmAEd3Mcn0GsoJ1XojSSOeHi0XKWuh4X2zUVID
 w68MazP+vVg4ENVW1NnsETjkJDKjf9i6c7u1fIPp9DzKNBq8eVSv6TSDnOMmPoAmjlEw+keiyIx
 VqL4RxHeYH/JOMmIMEIMjPg1o0fTI2jBdzctpnGHDNRgeEjZ1QlRq8kK5zr7EB7s4T+7DKL7D++
 zNy/l0SDga9LXy5BAmNebuk9CWsNq+nfRhKvKQkBQNAHumCR5YgmLjpCAxZ30AqPGgVns8VPzY0
 +000Kk6Ac3SOXeu5F/g==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17de9d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=oCdNNIS3-XoTlIKRhUUA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX8skoSkgevaiQ
 pRgZ9BixKaL9wrF/MOgfkIxGbPqMM2EHtq5q8xADIxvEG0A2bGqF9QvUaJHeVC67MFqlfxGIGzo
 fzTSW25tFTx3mcTro25nBywerD1Vy/E=
X-Proofpoint-ORIG-GUID: jeyFElj8_0C9aN_yzdRK0yLy2Aa7GKVL
X-Proofpoint-GUID: jeyFElj8_0C9aN_yzdRK0yLy2Aa7GKVL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On 26-11-25 12:54:06, Neil Armstrong wrote:
> Describe the PM8550B OTG VBUS boost and the Type-C port controller with
> its PD PHY, both disabled by default.
> 
> They are only usable when the PMIC Type-C block is not already driven by
> the ADSP firmware through pmic-glink, typically when Linux runs at EL2.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
