Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420642;
	b=4EsEFJZNs10Za1BRK6GC6sCRhvO7Rksuati7P+vTF6BznGkcC2FckG6R6bcdUxYQItAC
	 SLswIFMGY6zB7j0F/bPWNd47lSkhBiDEMAA3FFADZzX+PyIxcgIqPL5zGzUv/qGrKZqtz
	 oE8zirmbq8dmAmMuEDq6PvCcAW2MTEkB2+zlLzgRcU2yzCjkF49SVJnU4Pp0x0hBukSKn
	 JFjfAsXEIXBteV4L6FIl7UOwg72lwXbqbady851JXmHdFIWwSDGLiYoNlolkTAae7G2RX
	 sTj747f3tSJH6yuo18woVHU1yQ24CMJmxiy5SQfVpgCE1MHSK8AycV07z+uma9bYh/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
	b=LCWSgESblyzi1p/hR8LhBbH/WfkxHiOJrMsaCSv54OvR2xBp7aSCil1zlKX76K3wKUYl
	 nVjEhAIhJRe+XPovTKkd0PLrMRShXY3GWkrlOpmDUFjFy5oL/fp+dHU36i2sLD2pj8Q59
	 gp+XGcyUNvujbBNEPtUmfUzugRud1bj6NCSA4TujUNPI3Q8v651EZHXOb+0ilkgFkMDAn
	 ZGueggm5OVOrOj3d5sWMZdoHTvelsH4bH5gXM4E8mHooHvmMVUd6QE8hROHa58audbYo6
	 arWA4SvhTT4+wTfcKXbnAi+2VsiiBqZyIctcCDhkp84T4fQD9nXUpjQmdSEhbwdK0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irg6oozW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFEB606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irg6oozW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BLDS3034853
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:30:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rCHI1iQnAnft+j3WCql4QxZC
	6f8WLapSskjeW29MzAA=; b=FyLYWfS6gdEzTnhdLQF79vtN6qQO6UoFzn/Ut+2c
	TIKdFaEUdvia+FJ2jzq1eN5o5lkWcVRDkJN20Z324oWQu8aVjkbbcfDgNziwqIrb
	Lvq1OjPG/wXoICwRmR8l3FLne9QB4OjQLQbwspO4uCzP8YVOKKBlSnI+YHhBpDeL
	K+Evo9lbqKDC6WcTNqLymvW9LrSY2QoGwAdnwpjKK6QBfIjWO2Yti4neKeZMxoZ/
	yKvr7oeFOea23gj8kBpohNDweEtsdjrUfiJtsX+gtbfu+i+/QqyiEcQalTPWT7h2
	x5R1H7NzGfnTYX0/4FAE0bKAqjjW/hXOVsyyGBzUrWj/Qg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tq2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:30:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eae7c48b3so25174181cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420640; x=1798025440; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=irg6oozW1aATgBc+rwFcjojWrd45BT5cw8kwoYLyexgmVZTGgPZZBEVTviQSObaffp
         eQNzVQ3gi/IJ7wYwRLiHHygiiqePED1AkQaUteV9/7+P3nHxFOMOmLblr2679whkhd98
         cyfmOKWfew7dU5DIJjX/c/JXvYyOTHDYSGPlTPtNSkEM88juBvuXparMgvrUdMY87ZZt
         Z9CgZzf8PRZZixDZyGaRLGnlXHc1uLKUWx9Gx3qlEblkKV2KmnMSf+WtbMquIlqC+4Mj
         oqSMuJCx4CmM3xI1pvkmm3A16zKECHde66E0r+kfWxUsqSNgAHuD4FYeyS4Z7XO8AGk1
         aumQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420640; x=1798025440;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=bTisHy/TGMiBzhbTooGGL67Hrs02dEC8hE42SLMx4ErhL9Pb0HXrD9q72ok/WaPUxu
         pO1gAU6OmeZU0m2PdoWlRpnRqkbEDelYLccriYkV0c8Rn0ZWbQbTvBb3cmND3PU2XKIF
         B23upU9NobDHeJtBhRLVnJ4JKtkf8YIJrMSoJgaUeP4uzt4o8P2u3HOS8oaux+bmdVKL
         pfpbogTyYGKNM63HkZSE9CutPn60PaW1UcpAVvyDaaY4O/pNjtfntkzoNJ9Ix3P9MbIq
         GVv3z6GKhGrmEdJRBOWuGOyMkPKKA1ytwrM/BHuZeV3R31ZGRSjX0wrTKsEfUqmiCF4Z
         7oYQ==
X-Forwarded-Encrypted: i=1; AL+hErFSsGPpfiK6RCklCOzitvMRzLMc09sZWtVm7NHX/bNMQXhV0Q/+VhtNaWzYFnyk9l1VYix0jHTTQffD@vger.kernel.org
X-Gm-Message-State: AB4q+uEkle1n+nZ0reltba7TZGo9yh/8XuxEYfPVD3saNEm9RPnLalmH
	UxPsqB/2BCjmb/j5aVQTsyOVgKppAlGi8Zkj2JxJjhaWViWllgg/QCG73DgVoc46qewTNQS0ZDp
	ninDHiyxsdd03l6VmA1/I3dMUSLraKmFqXQr+2ZsLzNgGh7mkfUNttSNrqQfbQrBt
X-Gm-Gg: AZFdTZcVvzLyFM9EyCE1SXiQb0knNVvoTbRIhh0T5F8QVtJgEoSoZ1iMUU6T+6M3OGF
	JY4lTL8IP/N7hlpKcRtzzkVvVb3EERvoSm9ukEUHsD5lVxZFstvd/Q8aK0NegFFhmupAl9i6HQ9
	vvGgzbPiw+7G7XcVCIOgUZfw3vEwE0EB/TVCHpsZWvI7VELV4wzFeVND8yqfE+GZGy1MYFga5ga
	c5K4wSIKsXvK5gWyzrtmBbnffDWLBMi8rWn2T5hXqCrGN5+VnxwWdHbpdA8z2J9L7DIJ2lrT9eJ
	HB3OOPmr7b8fu3hBD4ZXlqsR7Nqw3XSNVn5Syi7X8xiYTgA/2LqcmgWIGpIQQiLd3ha84DHXcnT
	+A6NGNnjxCFZmWAGHB7xCpHh9vEugwlToO2m/Iin1WMBvdhVnwvk7+YX1iH8l3gk82XCY7xEKtk
	8=
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27305711cf.7.1797420640424;
        Wed, 16 Dec 2026 03:30:40 -0800 (PST)
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27299821cf.7.1797420635041;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm5286958f8f.56.2026.12.16.03.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:30:34 -0800 (PST)
Date: Wed, 16 Dec 2026 13:30:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
Message-ID: <grruv3l7hacrkc67eqw5d72g6yveh4vcuxmvxmdrlyhvxmcfmx@rso5tp3sbtdf>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX4NtJAWeIKXRy
 xiuRFuCwAFrWCFhGCcW+eOXIUnkY55DusmWHR8QtXOSFm9R29uATRwTr9LyXHM5IG5wCk9U5NOI
 F89jt8djcGUXIRZvAZWudn6CBTsdGtDH9/NlIqJv9zQEPHH9IWVnPBLfQhWkbgOB7hBn1NLQrLg
 +wkAm528sZ8PiYf9OurVwSsjIP6zDIVmpGAsRO8aDeaIm0BW2JiE0zdwk1jxF9jF1D1GtKiturY
 gzhka29hrIKhgwNj7+UscIAImITGMDt3rK8tO9gkVix7cW91ItjxO+q3SelzubSneZAvo9KNNxW
 rnSbQF5I5zfWzMQ01fWy3nWRMeFvsylhnQH5w0ItSvZP0NmR1k+GblRv5w9zgOBZ+ugCTcUqGNu
 IPZhpZrphuRhT4wCnpLvDcR3x+4yYaZd6l5Wwy47EhKBNpI0wNryB1aBFTagpALIuHhv7ggyFjx
 SI2gux36qeokOncPrlw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b227661 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=xILP1kl06CNe8KIXFOYA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXzodbym5iDlOx
 zhCZDEc1njNKzCId9FaLumpV9syKRZUmcIp5GOVDeMgulMAujbZ1C+T/3Wa0Vk4uTfvZlxsO81D
 NlwI1MC4yEcPggR5r+iZAcftDceVlwE=
X-Proofpoint-ORIG-GUID: kT1dl7F6I5qWSQQmbbGpbcM7VAERlvBL
X-Proofpoint-GUID: kT1dl7F6I5qWSQQmbbGpbcM7VAERlvBL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 26-12-15 20:51:40, Dmitry Baryshkov wrote:
> The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
> requires the CX corner at nominal or above while operating. Set
> use_rpm so the common probe attaches the power domain described on
> the clock controller node and the GDSCs register as its subdomains,
> letting the genpd core propagate consumer performance-state votes up
> to CX.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
