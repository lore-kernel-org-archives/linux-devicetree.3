Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844879;
	b=aysF+ijJlErty4iF0ozAmFVzRq29A3Zhi8TzXeje3iu7z2PdQQYKzQFdQtGrEMACFL2K
	 Ege3RBxxP4RARGUQBRLZwOYQo1QuM6rtm16NNECxVVRPW7ZUA1ZiNtahi5DCymNkNlVWQ
	 TZwxuxGbZbPhWOy5n/CCKaTUqa9ZCbNhfVO1+zLOd25lIwj2hHu1khwb8rua+WXVhiF9c
	 2uZkGmanizduTdhd2AlCaUurEBWr1DLP5UFCf/wIE8mSer3v/8VPAMGtFQi0LqC+4A1Ju
	 dF9e+VP/g/DitW2z453TYyqc1ufoZ7dbJX09MTfwVEjtj/T37g24o+PcRNR40QKndzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
	b=yiUSqZE7SFwKMvU08Xf52Iusgx+yIfkWbO9VmDQtTMn/dnx9Wn2zZQhgdekoXp5sqAwP
	 iv0xlM8GmwdYl4Y1OxEPIhcy2l2lKdAXbU7MIFQXZtY+pVMfeqDSAFwSxZMgEGWt3S8wf
	 pUZbOoWYhNK9VwtLQhMMhDSoo52vCII13l/GAquOVPldGr8kacuXWsHkpFqrjv+0jEyHu
	 hIzvDfrTuzj7UkBATwmBPDPdGqAyA4pHFGHvL6jP5jBEkhUQzwTRTZ2Zaz0Tb1Y7aUBXb
	 7vfswpM/o1GvOUWVen7OksAonP5jfRIKmr+liGgx1s5n98avhwYwUoin7lP/Gxhpq5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjkKR1hj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EB2606A33B
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EB2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjkKR1hj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pCLL1846844
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=; b=IC3qfmLsEzJ9thK2
	4Zg6m4AmAYihYx/ddHc9NJW1yVKx41Wi9vjWZ8uCY4jzJrZ8ItX04F5CdOwNnPMi
	d1zx8Hx/ctKszBvvCwwcNVgLjPbNOS2qQdi6ncCqt/eldngY6K/n424UCHSvzRih
	xoIwoevTurb1N32s3Dk64VJtYwHxvqWuoXqG7FbBo25f8z+3QYqB52DVinQuzIoN
	uCDfby3uZUgM3oIrOkLCaZrRuCz+ZkxV6KdoiRvOC7zIhBh8qFI4OAf46vM9+YgR
	TrdrhSo2+I7zCcjADQrDgw7Ypg4E2cjgR/cOrB7BW1xIbl2NCXFtUl7ACmHWW8Ku
	nObXYg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8jd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5608667b2e2so706381cf.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844877; x=1798449677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=JjkKR1hjVARlPOmGiYxCJsmMEmD93cXaggmjX0S7wHfycS9qCgFoa7g9KBfXKlCgHO
         c6e+wFHVQ0FiNH2PAYbpGlAEN5wftuiNxh7vJCLisEbQ4OncC9VKYwVqcGMO9GF7Pkyc
         XGH/vEYRPkB2qp5bfx9BE1VHtxUeHeuS0gOnBhCQmXP8SDAIbVkX9HiRmJf4Ps83rTif
         vDWLHHKooWPabABtrb6aJNc32QJK7JXXYQXGqA/EAwo1IpFKiTcUS99h3VkfTJIC3W1M
         gQjv8kRlAtoCLZ2L8mJhh8S1cx6+3IMXFMWIB5DJfQFh3sWc/G6oXS/vT2+oh0UxUwai
         SPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844877; x=1798449677;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=O7DPXfm8UACqclsGsy17QUMJKmNSYll3XNApujtQATJ88h4e0bY9tUyFLV6PmDeBH/
         SGsZ+9UQ6Nep7M01TB9FEtNJVvswZ0QQf9h8UivpirlfB4o5+spfElVRAZkgiZVJBHoY
         /VlzbkzkgPq9L3Y2Q6BtXsxsKZ/psjy0hS5nMZp/5erQwrgsbbhMut7hB0bnaD7UGncI
         yD1q9xj9/x73uJAuAMC0/07xbo2oV5etoyhNe3rqo6i2LkKOZlQ7/GiV7DcqPQPwhJjJ
         1OaPQS/dUBbINwL03+ehfD5ZZUUe0ojsppqVT5y7CPn1S1dwxrvVvK+fX9KPPKieQHe4
         DWgw==
X-Forwarded-Encrypted: i=1; AL+hErEL4dziX78ikH0yzfigYZRE0Ce5/qDTo+d7kYAr8qlLrKHHnfJ09nc3/25msZyWJvTaEU7GYaswM9ka@vger.kernel.org
X-Gm-Message-State: AB4q+uGRTwMxB36XADLPPg/NQ8dVpGdOfxpDEVU3CGPqFq7z1yAvJKpZ
	FpGmJ1jl1plCbDq0TugtwGXoJZyDOR2hqraqTRJEN0tIEylFDx67jZbD1zXXChgRIGbBQXLh2pi
	VQyRcjUNT1Lbzbstm6yMKkLFoHBNqAjkOGRmABNm0dSIj19kO2VAcuUcBtcj/s0PB
X-Gm-Gg: AZFdTZfjzROh8i4jtLO1HRGYkvuc8zd0PwpSMnTzYnnZB5oprlpgj5JJuEsK59I1B2T
	FtpHtf4ogtLzShwH3E4Wf3+pordBcuQiKe31g0s4GmJDvOJsVGR0Ma8RFT33nnD4iKXHcbjGD9e
	/jLmz/Aofh646IXV+RBvOlziZpW5IBCr5SVfIsNqwuZffjpM8ky80DQBA+HiUbZzjTEiviZQY3P
	LTzK43scsCoPKGTdmXbveDr2kN4lVroLtnpomQSt87tpSPVjAgkq4PzXTOrTZC6BhhO7jeLvLrk
	yEAUTaqATzQoOQh+jHiYEL4IhKINkWN80BHdUD76F1fwapBqnOdN97Y0TcJLwUWWhxaktkp341Y
	YqBB3yU6DERSUOZIA45wQMHnYHDDmFwST1M/U188hihLaGlyRz2R5AXZXFcedo7uVVkV0EJUUJM
	XqkTczbQ==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123769341cf.0.1797844877420;
        Mon, 21 Dec 2026 01:21:17 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768581cf.0.1797844876679;
        Mon, 21 Dec 2026 01:21:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm820365a12.25.2026.12.21.01.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:21:14 -0800 (PST)
Message-ID: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:07 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwieuC7WMGqOU
 YBLyVPUGvXZmBi8mwggMjd/EvDyHIMBKr1hu3PspveLvpa+Z2i6D+xYA6ReNH+kNd2g6wdBd6lb
 6DkQH62V9cnoMn4NHxS4O1Z27w1a/Mc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8VmHgHY4yeh3
 bIvpWwjMMyOhSWJzZoxcI3u+y6LtW2vzOu5KyVWT20Q8ol1ia4uaBHGW1C9Ed+fKI/xFJpkmsGi
 qwmGoTSq4d8hBecR/eULEGecF0GYWotMmYIfCUSIWTCOLZCOOMUNaK9vOZGGpt3bFSSCjPREPxu
 sHu6JbozrDvosEmZFrV14RB4a7wpmeYQQqFSNVXg4VeLivQDP1kq5V8Q7DFldsKIaWyGNS4i4As
 f+snBfkpbboDVjH/HZoUWvo4a2ED8zadhj6K3n0CP5mhFPZewdxppUVSZcKlVfT7QeQXk7Ae5Ym
 NOdLf3C17kmt2USlbhUKOyof2+9huasTLpovjaZDpQlRPjbq5sONcu853GhNY+WhzMK1opeoJQh
 2OHN9aFXq/6t/S3Y7yHI+fpYEiYUS6YjG/GXYsQ/rkL9P0DtcuGxs8zXtwIMJudamuwG0b6sDw7
 3vVjP+ycia2Es3NcTRw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ef8e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=WDuCb9DdE7Rc0gkkoWoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 1LTyhP7cY8gdAF9LLO5p40CcF_DPEMMW
X-Proofpoint-GUID: 1LTyhP7cY8gdAF9LLO5p40CcF_DPEMMW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
> 
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This belongs in pro.dtsi instead

Konrad
