Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413199;
	b=kcXjHNOvw/neft7FCFzeezAfbFd9oapCVf7j4oeESnHL1bKPGtoXWp0wEJl7QxudxnGn
	 RQ8dX+u/t1I3U0nRpgwECyrD6WqOq+iNxZa6BI31IjsZ8SIZCVAc3QxrEFCkdaf41qnkX
	 Y+ZmAqJvugscZ7o7Xonxbs3zmZdhh0zFfH6uBw06Fjf8RwdpWPZ9u7Er8nquZ0MtpURkb
	 QTdXZd6VUPBkglbM+gLpRVdINuT/9K6Kcr315bnl9r7lLEtbeMZQVSRfSPuJz+aLqE0o8
	 ssl+rp4fFH+Yh6ETVnMI8DOkYCaII/uWTd49Gp92ypQ/op2/YFfVpjYOFZwTPh6htrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=;
	b=mZtCeHTzQnPr/s4KsEJbQf4M6f36m6AA4gVkQcpxxh00wTofefHNCjSNm2kWruVf2wz1
	 EdVypFfLS48zHgrChMXdPxNrD1EyXzhaDIO9p7CwVq5ieDLUw3pZ9e9cB33esB12spBqk
	 WcfxRNyvEJ2TWjqUiNjSNV2ioE749SqjXqYxtGo1kynvlf4E5UsoqeDKltkP/2K4hLJcE
	 AWPuuk0dxWlhdJtKYnd8+PX5KNVuDFGY8poJJ8n/jkA7C9nFLROUSIbGcUsYTC8uPn9UG
	 n5AQXAqpGioaLx1vCnuS4PQKy8GCoimKEbmg4Ud2rcjueQdqwoSJNWtBQNeoKzsmTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA1ZjLvG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDLBxbyF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B56F606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B56F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA1ZjLvG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDLBxbyF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8ZuvS2965115
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:26:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=; b=MA1ZjLvG68CZAsdt
	yXVCWD2x40Gpdh3Nl6EAtc6hBPBA/kwsYyeKf+Fpn1wscX/XY6i0gdw+L/NeuYz6
	dDS9R8IF6ZVN4W8IF/mFlN/tKF+USxnEXbu08tUMzX1+TuAFoAIo6WqI6sBeEVn5
	HNUU3hL6sxDtD+pS59hDZTmNM2NFSpaQlH7glqsYAdiT7Dyod0ToKCuXYL6vcfyH
	apOgCOho5xtXQJMUxG9yV50/TgIM+5wui0oi2Ej7uYjM7X2BEyryf8kzP4J989Ui
	ocUoPsEd6AJA7xpZaVAInLxmsuwd3QZA7nqVft6Mb//LiqlN5/YkTAfFjrDNyao+
	hQB9Hg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a883x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:26:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9460411fce4so17348085a.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413198; x=1798017998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=;
        b=IDLBxbyFo/UxvHZQetxNVcUt3Q9ulbqQu7xJkzbrdhqxsrA7wQG2GQLJa46937jKF3
         Ew3cB2x2Bv5xRZVnAZOyUoWgJtw/ufLluJnXKBYxCGQK/q4BjiWL+uFw0nrbKzkwzKVF
         +dKADKh0/JrZxVFnh9Fuw9IHzj2t9hFaXKXVXwpI+cdlnjqfLq9VeTFHiSOU1/7EEWkB
         irwDgt7XfVJSJsQHeUFwMHyGHULagmaSPQQt+Yv33+JZn0rgHsM4qKOHbfPm9M0dtff1
         c3zsfLzxGYXUsXpsK2AMTmuPUpNpwvWCWF3zz7PCaZFDnVhZf6t+211IAXHTDVz4LheM
         kWyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413198; x=1798017998;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=;
        b=HvbMvO7181cLxfUiadkWFUCriYWpQ+KVcNcOiPbbqkzVOECx/Y/8EmjWmKlw/Hs0y8
         6j/uEf/3PSauBiZi98pwNWUZynDAerP4veR+YsXAWURac0d8UAxpPL9wR0e/CwN1oGdD
         w0RFF2IOU/vkapdxWwx8dUODdLUCCob1VlimB8WN/hJJTfP+4wqrWlpvIiBYAbsyYRpT
         JSGhRaUkU19zallh3fML5bdjVn3Lm+LiK2al9gsxPm7RorqVrPiVv5GXfAvWBdfPDeuL
         8kvAqfoySkZeH5l8izTTYEpNFGBnSvLiEn+QRPqZ5yXfM1ee1x+MMCZdvuhMb45r90Dq
         RihA==
X-Forwarded-Encrypted: i=1; AL+hErHAMMiRVoGuzalXPqIeDeZaVmTSGACk7ztCLH4cIn3cSduN2y5T+ibK1vFXVDR5JlsJ3H9m0T5wk9x7@vger.kernel.org
X-Gm-Message-State: AB4q+uH0GfbwAUt9uK749Gz5VBNb/kCWOs7h88mrQJXj667eOezMrHIa
	OBgE9aPcqaTppKGqB2DJqxsCANycHbKOWuHEYP1V/zOOwuW2Q7O4CC7My8czphg4wCgCHccBqsn
	k/RfYcOzGM8qPkJcIxK6rXXY4WDqSTFBuVKPxw9hH2ynOoXft72CTiCf2W+Zmrtxz
X-Gm-Gg: AZFdTZcPvpqbr8RZTVi/PFrnFHP1cKUCqN8g9aG+oNuBikT8wzH/nADTzeHeTcvMpQ4
	5tBjmXkNX+rXUUtOUaGyUldgbdN9QPuRbI/CYYUjTKYdl9GM9Jr24hPy5P6RBuLVxb+Nex3G8X5
	DqdXm5cNgt9dL703+UTR8ERyBdU9CTl9e7T4Oi7NswWPYZy3AYxXCQ836IE1eLroJcSztjF+P8j
	YigzZ1xDsLnY7Db6bARDG5FIOn8g90XFiNYqWuPnQuIDNoDepZSSVs4y7yXlacR6WCZjpp8dqZo
	Is6eWmngS3NsRY2JCdaPzt7G/d6C3B8B+mO2OEVjjVV2jse9ZQu7wApdMoA9D/n0+Y8kt4l4QRt
	C1CLLzBAZl5iHq/d9Q7345/3gM3RJpZJi9pi46nGq2Q70+vTje/doA87aTpLpZDcwP9EvSLUrJL
	4wCoFDVQ==
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331983585a.3.1797413197805;
        Wed, 16 Dec 2026 01:26:37 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331979785a.3.1797413197243;
        Wed, 16 Dec 2026 01:26:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9986661cbsm422905a12.5.2026.12.16.01.26.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:26:35 -0800 (PST)
Message-ID: <d436de34-807f-4f21-af44-aba95e05b103@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:26:32 +0100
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
Subject: Re: [PATCH v3 11/18] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22594e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=NmraHmMJ8yLpe5Xe7oQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: b4gGK-zjaQGdOSwVZYfYZs_WW8LU6B-i
X-Proofpoint-GUID: b4gGK-zjaQGdOSwVZYfYZs_WW8LU6B-i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX2lgL45+9U74L
 WJwX+w7vJULcSO+Mh0NvU//AFIs00RtZFMVlNsyB3VyRjOIlbWLDG5Qpy789dcIgKZMRp/8qknv
 NR0xwLkhqjPEjw7MV+79tG97JmB23eE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX1Ajf8RNeGyCG
 8ysZxoBpP7qCwpeMXs0BihK2DPWZt+uGyEkGhx20YPF35TGK+p9/tudqYWRa+t2xIUC3mAbg2S3
 mwwJOZ5YjqIzj0hbBPp+Vbyx/oc6Umq16GL4lC3LbLZzupd9N3J99ZMsZgFk47i2/CEcroe3v4p
 qgWFyD/MT3kSf+nB1KuRO+emF5pyfLVuXBYWPWYHWoy5/aD+Y9dRJHKUYfvmYYcoaJvFH5VZ+58
 5CaxcbSL95ny2hFIiV4cpZRDLjbW4Eqjm8hP9MpUsNSu95fnxhI65mxnTVIZxQnzgWiDRBVmR0z
 XWQH4AbJOef3UvydhmIdPZmXob1vsTYrXFFo8kS4Z7MfjMF9rWSvvpSNxRba9M1WqK22n5zJSbo
 i0OeJqpKroLUwYVnz4Knz+LplmyVT/LDFYdV77v9tXvDtihWLiKVqUYP06fIoUnSXeUpnM8QuNN
 DybfYBCJLUF5nJD686w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The driver reads the transmit de-emphasis override from
> qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
> so a device tree following the binding is silently ignored and the
> default is used instead.
> 
> Parse the property under its documented name, falling back to the
> undocumented spelling, which existing IPQ8064 device trees use.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
