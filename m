Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517037;
	b=mvcbcrD+9tjCN0iLvdkwSLSxqmCgKWOFELial2t7d0ujvMLtxqs4bfrPiLHKsE7Pltr0
	 O3qnrK0WWHuHRsBVw5LS03R+GY00pmjtlljaJxJG05nUIHKgWqKow2lhMc6RBJpx/+sW6
	 efPXHnIfi2xGK3zzYg0SHdu7+G3i5ARy/f2Ni7yrmFm+EDkvBsK51guY/jKtkaLe2Qg5A
	 IRL1rH2+olWb/lG1NVgRq1mQUhnyvMF4OzrsjXTAEq2uNWovIDzQoMmRPKesTdiNn+TN4
	 A5SBxRnq+6TfiUFUzPqX8Z2ggcO+XZhTI6vsKMfyzA3bCmclyUntDe9eDsjVA1xtSiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PX2qfP3GYbqvY2xQuJZ1aB+nQzG/a5MyMSZJGs8+k+Q=;
	b=3StAyRvEw+83k6h5fQPG/qL98h5jS5Ndeavnln9JyrjhPX2xWBXO0p8uQHBeOi4zMd+q
	 M6Ge7ZEiF5CsV3ohpQYh2IfgGZCX4jYNvdUrTJrWLvWoEm22eaaY+6PUQz7Q/M/hFvPzu
	 M1x0Q7DVgpJrh0+zkFrP6OiiU4rp+b9xo5xpxGhWdLBVOtK78P8pvOobULkkZCygxdaR3
	 nes28voVpM4cl0RsFkv9ooKBlGZXVpeYb7jK/UX0HOJmqXj/TnHf62/U+Uai7VN4EtOPJ
	 33jVWvRm3YKCmi7guFQCHInFM6w2Xy7xn8zTAGu2aek0ZyqdwfJoriJy+/nZsG64OrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E98jb+NI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfJrfgHJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD8A606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E98jb+NI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfJrfgHJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQMEj1322278
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PX2qfP3GYbqvY2xQuJZ1aB+n
	QzG/a5MyMSZJGs8+k+Q=; b=E98jb+NIM1I37/IDWKKuF9nnlj/T8/yqb7vea8xz
	SonU5sq9pkv16AnCTxkTeGY7VmCmFT+th2HCMAsgcWbsaNFyhFcXBhNMNXTFhfbV
	wRGAD3j1dKw+iBb7LW8+b0FyjpxB96S2xJv8i4yRmhud1MF1XGL8Ic5PWkBbdMjL
	iuGDXfga39A7jAoIFWDLchWsyvc2SGwUvxw+z2ux1OyzcoiVPu2ZJeFfYJ9IJoMi
	eGnFT3tVA4kGMiE6349QP81HpK0wfvNvr7FtpnSFBGHFfA+PaH1Wn1nyP9Ua5ZC3
	jKuOGtWR0KXVW1ujdI9GiSBiopHARTQE+fq7jWKbKanySw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveh3p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:17:16 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c5e34c00so52155e0c.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517036; x=1798121836; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PX2qfP3GYbqvY2xQuJZ1aB+nQzG/a5MyMSZJGs8+k+Q=;
        b=gfJrfgHJv+hAMDJQLmD6MpCa5IgDXtfJ8NXY60rthtSfUqjAiwT/iyuu7QwJRRq7pE
         GCQfZWUwAkRHBxJh/lheQ4iavxiRY3qGyf2TEC5ONjgnzCsjgQJQ2OTh6PUBn9/DnjRV
         nq5egYF4JWIfX+uvUquXL4niRv3AopR7XVyCFxQLBUdwMYDVz8nFohofrnFdwpm4dr48
         ncoWLXyZwjodPlkRpsxYq1GniT0OH7P1V4tciG4+H1U+BqUeBEbZOncjF80ohAyS63PY
         RzNECeybNUUYsVWlUZlWdsQ3dX7YKAM/nd8z7j4biLhPYClPyInFBuraSJjwjpxxfiID
         hgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517036; x=1798121836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PX2qfP3GYbqvY2xQuJZ1aB+nQzG/a5MyMSZJGs8+k+Q=;
        b=dhBaHY1+XwLny/qimKZm+NiLAXcN4n6imVq2O82+zrWWceOHakK87lcYDFxSu0WjbB
         ZA/ZArseat4GP0StOW4hKy7h9mY1Dy7bmrkIF9joYHaH8gY7iG4c8ymgFOUQKTERv6cg
         XxXJKu56tRJjLyhYB296TvGdzW9y+SpmWiFi1uWKQEf9HFPXJ5YD7dk4wozM8oP9mi0v
         kinfWAHjrpoGK7QrdyvRML7IN4utXO5zH9bVxsQrMsLJU9/pkxppSHDZCWYNx5ovVstj
         ffbBFo8WWyISbpwBTR9aeOhCMQ8h9d8dc8Ar9EV76eAaCvKh8a6BSkpUttlwWg37A6dx
         buFQ==
X-Forwarded-Encrypted: i=1; AL+hErFBE6hrmROXfi+2U6icaGedHfZSp5R5XhyuKZPEGEB+Rr4J1YPBqevJsml6o622y/3l0X/BMcTnYWGQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFrbI/avv7p1NiuvSQC/41pfUWVQxp1wTdB1dcC4CQIfiZfI6aC
	bIcr+kHnSXQeCrfG3G8q6+H3Oy1IOhvT4vRV5ZzEJiO1CKQv2qecGH6riJRQ7anSOrAzKzaHbN8
	2KoWaFpi+VyZpwVHN+Mei9IQntsgg4YRvs5slpK7yA4qEieNPekpp1Fb/veqDcJMp
X-Gm-Gg: AZFdTZdZTT4Nwkk/OXbbIGqJUQTpgeX+tVvQEPKRFSNP6neWro3I5OC7ASrC2seGxh4
	sGu6FZAsKgm818r6MFOoxDGT8V6MHuCbyGOlnoW4w5iibWq/wqXh9zwIv1w63cIBoubWOOgCsqr
	1whdO7VFEc0Bbfys2SICQZnfKXi5pDuxN+jI1eyhSv6bdFP3H5h7AEpQ0mteAn+9zDJqQ6oUe9Z
	l7N5aZUxHulwmwHhJFoi9p2UK+A4fkz0bhvR/AN7KlXf6x6wsbkeu8pqo+2MUCPIJlI4BAmuYHd
	yIrvNhRkdXnihQhCclGZR/0MJDq8v7ETsTnlqiCl9ICh1i3/oXEdxTAWJifQC9ez5CG7PFn9iIA
	CO/23V38OehDVbk110G3AJaEL8XgpSp+Aje1Q9YEzj9qdIpsVWsCr/OasgqmsSdK8FtdKKW44pc
	j0
X-Received: by 2002:a05:6122:e233:b0:5ec:b4ec:e93f with SMTP id 71dfb90a1353d-5f1bfb80d3fmr602081e0c.10.1797517035519;
        Thu, 17 Dec 2026 06:17:15 -0800 (PST)
X-Received: by 2002:a05:6122:e233:b0:5ec:b4ec:e93f with SMTP id 71dfb90a1353d-5f1bfb80d3fmr601994e0c.10.1797517034783;
        Thu, 17 Dec 2026 06:17:14 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm15822360f8f.44.2026.12.17.06.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:17:14 -0800 (PST)
Date: Thu, 17 Dec 2026 16:17:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 08/14] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
Message-ID: <bvnq5ngyxrqpdz5fsa52hh7fbkdhxkpkjidoiohjxqvxeop6a5@fdk6wcxloiv7>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX4FJQJzLRJFjG
 L5Tzh7paFfjOTz/nmsTJ/WCYjS8nVmwIGRnVoruNzI9pkPuP/um9SAVEH02+rOU7BWv1LaKNySz
 2ZMSCnG4GA3R4DOCUqc+ReF2wa7nH7o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX8c47YXNyhQ71
 HaBdm2S6qphZCn3eiND5ZBu4UPX+oYyRJh78fH01Dz0JW4Q0O4E9WwbRTjSYd4FxU3SCdcgx9BZ
 zTlwppnfELxmCxRXBeMFENKiovfDqFRotpV8+GSxN9Quo8Jt3TfNdzaeflRDCr8r4jbquWr9FkB
 uCXWOx1EFz409TIYGJmUHESj8kYz5ZoN9PzK8rGO0S3NbjKAxS1FBuwdbPEzBwWGFjHwlYNOP5m
 hA68IfeL1WAIOHEa3p3+zC8SZMIdJNDopF9Ge7g3WFrqfWKvPJ5RBTi1fxsqDNG+3EN9jiDx7pS
 t5KKlf4xVciWxwJOHDKbiRl1978bb+GBwQcwWEQBmz+TdKaW8F9rnlX7YcVs1PsI5206uxMviCr
 FUimAE4r7rKvQ5fZnlpu226ZxS1jnlyPlFxFfPR5BrQlyhOYPRCHWzuqQsVZSovbdpngxuY90Tg
 QNHqNlcv484OhPDysAw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23eeec cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=uvIoIGs-bcT02u1HiTwA:9 a=CjuIK1q_8ugA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: uNexR16G60d2nOrQW37QD-UeIydm7xgW
X-Proofpoint-ORIG-GUID: uNexR16G60d2nOrQW37QD-UeIydm7xgW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 26-12-15 19:14:46, Dmitry Baryshkov wrote:
> The XO clock is optional, but any error getting it is treated as its
> absence, including -EPROBE_DEFER. If the clock provider probes after
> the PHY, the PHY silently falls back to the configuration without the
> external reference: the HS PHY switches to the core clock, the SS PHY
> stops using the reference from the pads and fails to initialize.
> 
> Use devm_clk_get_optional() and fail the probe on errors.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
