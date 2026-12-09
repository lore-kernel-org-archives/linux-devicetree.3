Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798917;
	b=SmfC8HuIvEf2XdMNYzlHgrlKYtIu9G0gh36O9c/1CGApeHGUBHD6fg8U/CAOTkM1t1tE
	 l6feJrjZ4s/db7vaDRnRZxGzF6pzzK/r2p5JEHYpwugijG+dGDlzMiRxv266zqBbClWV+
	 Zqr8W/PaC9OxacgRIPeEHeHYXYrTyt3rR2M1D/ItzeENf39iJeZ1RjZim6k0o7yhpqNLt
	 vLZilVR0rOcDGoI3S5pVQIZZCATtO7eQDagkdyngj5hKv25bQKYKzAG3fR/cJwfpvgOnp
	 4yleZYlgaTNXwJIAgU4/E5IoaNeAYwAQE/yo3Al7yYTfUXR+OIoLe5zu9ZfNSxCe+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
	b=UqOiBdFADmsAWPmf0HhJbhdRRCbP78g7cE5FFwcqa46gl3uF4HXqX7deQWCCbYX4OUtF
	 AE5RVs2KFvc823hhHg+BmIRvRoMqVwQvp2EQIW2F81zt1sNUNXl1CVfAou72prwlFYWz5
	 +s2pmRQxhNLNMjhhwUEXOWGAYllZ/doRAvlpGmEyLV49uYXQQBsWPCG6kiGKdmCNyAyFD
	 Af8RcryqhCBfkvDZrs3axn3/VpK6TmFIn5k90auHJ0fuP/Ui5hRkQV01WuCLjnezUW5F4
	 u0MagYoDLJs/hyva3I3Dp2VhRu0Txf/5rTPtQTY3XEuYO1NpTqN/maCWJo4kfR+coNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NMzBn/u6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKEIOTeM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D12606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMzBn/u6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKEIOTeM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94j5053868105
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 06:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=; b=NMzBn/u6tBJNq0qL
	k1kZ2me6X9f+ffoAdrPhnS5gZZrhnWTOj/0eQujVyqhYH3QlV+Delx8pg+0u+j4w
	MhJXeFFV0OHs9Yt49q6ftzyFvmhjRZZKEmWeCf4uwaphXTcxfsOdrNJIOLLs6NUk
	Hic9wZtu/JIPIdXb2bT3D+D3I5ui5QDZJavnJIQYTkzBVI/01FpMh9+EQL/g6Gtn
	hvEfJwKpXzKpmVX9Om8GUjihUE0BiahqL4WDyIc4zWYYR7fa6DscdWFByEN33qQ/
	NzIY6wo0FOWnDwABbGCUl9orflBtScGdDXPoZftywu6C+6kCsuHGAz7Ksk32LwtJ
	A+Zw1g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1a93x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:48:35 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so505237b3a.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 22:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796798915; x=1797403715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
        b=HKEIOTeMSH+M/VZ3LN5P0viJJ/4IrTXPHrqsuc+Ukn5hDldfMx4z9JbzFR8rWZS68i
         WxF34Go2Yw8tgiAMBeSVaHDP1B8PVymJhZpeob7hjl9RlomS4H557ocxyW3mUOoRnOwD
         7jUH4OJ8ESasj+iF/iDIZntVL2/YVLD8i3oT8n4WHcbg+2MFtOlcM8ca6UV8FbN8Nem3
         LPyLMrAzdJEEVcBnqW/v19Jnv0ahneXpb2SvHVjsQ1XHtUGv3loZhGTszNfZbj526I6f
         6/0erPOymKAI25g1CzybQKzqA1ZZodxvctuH49x7Ezaa2L4t1yEnH3oeSGyG8o8ukF1l
         cwYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798915; x=1797403715;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
        b=ktXM1mnXotZ2RQQMWB53VLvfOZLkE/kKO6QpcWeSNA7UaWxwJrmzR4WtaThO1+TI22
         BHufRm7ZoX1+y3UeEFJPvD2RuRZ/FuwgmpTgRVYPgbwLEmkLWrUiJb5jtNGPCLXmZ+Lu
         ctlM/Nd615eTGgNWqBiw2T7MbMu2JdfGvEImaZAZ5HuCXk0YG4p8SpEdbqVSkFIRMov9
         /0+9NMFoPCpOkODsUZbNjB/V0KUN+VniLKNGeCYYt1GJYCeA37P1vd9mGrWg7jayAgfp
         TWSwJUXlzRNMcfBvZ8mNfSyeM0e75EI/IJ4NAV5mFOz23haHZTIH3NbIn94L/m/8INi1
         08ww==
X-Forwarded-Encrypted: i=1; AL+hErEjkTARgEiRdoM1Bmwl9Q1hxCKVkOvjx39bd5BCw/6wa9MwLAShktvOZm/KEPrWEEpcoa2UIhRPOC//@vger.kernel.org
X-Gm-Message-State: AB4q+uGCrSYDkMyErhiJgApAFs0D4KNYOqxtJtBivZ+PivzZmGC0lG7T
	VhwYXo8kEn5K+oSNrIEhIXz2BFZ+ZK1VcFy3YDdeUfCPsSNpmVyy5i9fxCNfVVk6H1eWhjhcGzJ
	EiyYYFyjDfKmWTtyqvZ20+yglJihQ2tWpij8BRSnfp2vm9t0bojxZwIjVli0+tQ+Z
X-Gm-Gg: AZFdTZeXbG78cU2fWKOXXsWR6gZqJEG456eT41yiaOGB+m5gAL97YXOT2T5hdS9ZVNG
	NlYuZPUA1r2jQxP7mC0mBKPOzU7CR+GP/RDwwsH8Wi78DYlprDWIdctAu2M0gppVbOPVHo8J+nS
	uRkrmD7fIhEsQ7aSELzFHjSnTGjJ+Bkrz4pCAH6051HJsksWq4d//KvlSeTKrRefag5E5Y7B+JX
	nwRcQjAia0YCzVXF3gg6U5BWx1z9iOVXeaK+0FsNmRfyc9itBuj0k40SA3e5jN075+1ogzEP+e6
	x46C7OEpB9gDjAElreUHnvJ0T0PMdWKLD5ZejnIw+esZxDaqMdaxD1NpR4ZXPWlzGO2QzLPlS3q
	fH1UzoJrVnKfuBGef/RvyQlFMZycQMoi1r+MMUOL/5jGMq4CWl4POVLFAljdN/cTbQOPrzTiaBI
	qAFQf6O4oUXztGOB5s2CEBPGWIPT+MzZiXEA==
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr2023832b3a.23.1796798914803;
        Tue, 08 Dec 2026 22:48:34 -0800 (PST)
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr2023810b3a.23.1796798914358;
        Tue, 08 Dec 2026 22:48:34 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm1029507b3a.48.2026.12.08.22.48.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:48:33 -0800 (PST)
Message-ID: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 07:48:25 +0100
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
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: iD2bwHh1aek3QoiZcuo52SG0CkrYyD88
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18f9c3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=JAnspNoV8rqVRTSscsYA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX4f5Owqi3IREL
 Z9wGFUb8+pbrh2AYpkozMHj8Cf5vN8I+iKg1e+0Yk73ofHgIukK5Dq82kgAxWacSuwXu7MLVpmC
 MZWvndHiVRt0ucuDwYmqfU327M5Er3s7HGk97sPysi9ubKkXsa8RYzL+EgAnkA7LxhzIywkGTMZ
 WRo8gA7Sx5RXeiGAkaNUSJ2TWZ1VActtQWTpjEay+uez0j2DYTFBGIR3enZCPAqmSA2UhBB+Imp
 cPJrbg4dAL96HKYwpGLameLtyx/CI99JJEMLGXWrr6U3KB7rcZZysIOMs7siUdpk7/djeRRpJbh
 KdZ2hHeajgc7JmFHjlx7R1HBIdYI9mlkIzt0CpiSlDVqbnrg7zrU9lMA8S95ILjJDrrqNLdKXTz
 HWf6D9eUAWowtY9G83DvnMFJ900YeF596T/fS9gd85mMmpdWoDCEjzmggfegZzn40KNQpBWbrys
 1EOqueg036EHKyHsk3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX/wxJSu6RP90H
 i+Ogpr1/4XLOE2fcI70SHDJCjajYeHL13WBWzSiP9SKGIFXyfKkih75WplglcUflAXH2eJQdu+D
 +pYj3r6woZyRTPZ9pvihk4UYKWj9gp8=
X-Proofpoint-GUID: iD2bwHh1aek3QoiZcuo52SG0CkrYyD88
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090023

On 09/12/2026 05:44, Taniya Das wrote:
> Are you trying with the latest build combinations? The policy is
> updated on the latest builds, so please give it a try.
> 


This was reported as of next, so it is latest build, unless you meant
patches merged after that next release?

Best regards,
Krzysztof
