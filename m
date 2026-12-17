Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517270;
	b=fYGm8+bEBVP4XtV2cYhc0nX1Uy/TBhL0vjyDTcWjJWXkxBkHoT9s9EW8s0yCZu21Q5ao
	 /3LiLVkkribXhDJfb4QemZErJV838jt/AVKY5eTMqMp5SroV+wQibaannv6FmKGaZpZzN
	 5lUTfm8rsyo/yU2StUyY2Zv1hCIucSRNSD7wmT9MVYshcWkvX1yFTrdanBBzRfl/U4OVJ
	 Z+jarrFeoJBAXeIEAPR7f7L3QOndY0XjEKeA1csNkzAnp2rOVY4PXf8+XcTJvfRIDausY
	 sa3IEBFlftKiRGH5BNX4aMXzoHNlkJkmpzs5Kz3Y/ux25c2b5Fb6bxEl0ltrowWEAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AFanR1bKeD15qJpwq66VciPliF0L9wz/1HcGJKWcD2Y=;
	b=dBQL5QOjJK6GZ8xgtQ8KYAkBG9CxZO6IwGFdQy+VVyGgO2iRV3pWPZ5qdvzpyEJ64Gk8
	 C72w/wzCswwhL1pRqFFCLKdTwWZZwKefMF8KdFTpiGKe8j0T1+AQaAiUy7ZXRKPlZbYdP
	 sKgrfpzMDTHaI57O1LkUBDzb8W7mqn/5rzQqIB2B1m1hLHNzcmGKrM/WVApEoUa6CyEf1
	 yd3qVfdwlLxC0XG9+o579njm/0rnvZaz/MR1jqUXOYWH+Hf2OXBfha63BZMy6aO2ScZSG
	 cLq9fZ6TbUd6NVvcu7NuS4MCefJjD997jJiPr3dI85p/GfoWrv6mZQAyt1FLSbV7lUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPFJoUqD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey8TEyXT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EF0606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EF0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPFJoUqD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey8TEyXT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQPFl3289095
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:21:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AFanR1bKeD15qJpwq66VciPl
	iF0L9wz/1HcGJKWcD2Y=; b=WPFJoUqD48pEARv8Hj+Pm9nVvJsPe4EvwOTgXkH3
	3lORxRlj1pUcB/haJJ2bxsx170hwAdd2GnmjrwfU4lofujOe6o1q1981Cw3WaBM8
	80kFqNkw+Xmm5nWluvPnKFfmFTs+JSZE+/eIBk6zgLp7fXx9b4nahhwGfdpfFn2g
	cGC6yVF7pwCo6SxOtlQyPbsXjgIzV+PEtxsXxz1K9iDsra7Yisob6BTVWNpPfphH
	PZFpQi3DTslEDyJg6RW2NF56X1R+5ObEwYnZQB9pVkWrM1Q3jKGvbO0sLBBVXk0I
	5tePTxW4ItKswN2Hk459705WKssP0t0EuQOJ6M0zw184Hw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhktx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:21:09 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a18d4e2c18so93521241.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517269; x=1798122069; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AFanR1bKeD15qJpwq66VciPliF0L9wz/1HcGJKWcD2Y=;
        b=Ey8TEyXT1UyUOPkRIUe+L/esVGLXeC17XfIVBKUPKfYTMn89/Z/P+kLC7brslrFqMJ
         qXOP41tjdfnxCrj4ckUtkqinToVGicpJfxePDQVBMzQLuDF9sYxSTgxLOL6U0bkYxfo4
         fyuGqDpeQbFRe4wb9l057IVCBueL4kq6tGf7AxSyueT2HXlVxgzaqUcGWUUSyzICZKI/
         qLohtcDvcIPm+3/FNaIeeUyrWqYtOKZ7zi5wfUFVLvcFUd8Z0vTgL6KRxfbRpyk7MTGe
         5ru0YM5NXsaRN0pi/+MxCVY4tGLc51YuwFMf1qazAdTneXmFLF01LWVbo3vxVM8pBZSy
         4KRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517269; x=1798122069;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFanR1bKeD15qJpwq66VciPliF0L9wz/1HcGJKWcD2Y=;
        b=d3MNLxgVDEjYZ+ByvgqmnJrXfJrqAf5/LPzHMfQQUX2QtP9o7bfohU1kp37tBnEe+0
         7dxSpoWQYff0Toydg2evEuAihde4YDHFhnqY5lqUjzsxWYRSnoTKvbzpnfjMFFatxuAZ
         XqM6zx3uXvq4rZ0nyueh29BqpdJf1ZPnagXbxVXG+faHeVDGvHC/KZMK4siyzYSGs76U
         I2RAo/jBWrhLdWx8WppLc8QQWIAE57p6uUyMgcq1rRfFvRwNHk1dA7aJKkYvhRBEbs9Y
         A/ZAMkuavHf2cbU1mfPe/w209vddXtgNrtlJSRZQsCjIrpMax0umV3a3OGuShvdCAKwq
         GPdw==
X-Forwarded-Encrypted: i=1; AL+hErEEp8icDJ+XEMBpLrfg47HOjYCcvF7qkyne6O7RBTjyS8IP6n+yOektz64RySzZ2mGCCUIHXpbN0XUx@vger.kernel.org
X-Gm-Message-State: AB4q+uECZ1t5in4pvMdygK38tcz8lK/JZEX+V6kAzFct4vkQY/qoxzbz
	ht2zQPxpB6pr+JMmx4dAvazGQE9rmOYbD6p8EZvLmcz2F9uLcj+Pt+NazSfTGVyQKNbsBkvTxy/
	PY5t35tZvbNGNV8J1qr6W6Gzwk1oqv3J7p///UxCpPcP0pCipp0YHWCaDfgkll46q
X-Gm-Gg: AZFdTZc7fKzVnITo5hUgNNDpVoaQvCZyj+uC1BmnEIE2OIDJynlkCTF4bdjI329u45A
	Qb/xcrXtYYYdbFuMMHe+rY41o8/ylVXeGrX8OY2B0WYkN3twFrdzOPpAuela4T2zSqQnxNTrJ3k
	jDWXT4SBK3pFwwG39NDFnRC9o97ybGeKCxr0k0NSVW0zScgNQYeZEQK1d61xsKhfEOWcx0o2NGE
	n2jKWy8rpeq9bRKa2er8gBYhX/Agey2r3cnBrsK6Jp0F0dZXNl66OlktYC5BfriV52VFpRn15Ed
	xi8a85h5NWhdoxKvDDazutxkY75r7B66Mr+7spFbjg5375WZohNNTnGhbOI0RKHNvSjs96wVxIJ
	0C1OX8jORuUVeiF6YkUK1bMstVk9CZyGYA4+lPnxnpbMyoygle58DQgJiQj2fWXA0z+TDy175iP
	92
X-Received: by 2002:a05:6122:8f0d:b0:5f0:4c45:7a07 with SMTP id 71dfb90a1353d-5f1bfb60c7bmr610595e0c.10.1797517268706;
        Thu, 17 Dec 2026 06:21:08 -0800 (PST)
X-Received: by 2002:a05:6122:8f0d:b0:5f0:4c45:7a07 with SMTP id 71dfb90a1353d-5f1bfb60c7bmr610551e0c.10.1797517267898;
        Thu, 17 Dec 2026 06:21:07 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm7670742f8f.16.2026.12.17.06.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:21:07 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:06 +0200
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
Subject: Re: [PATCH v2 07/14] phy: qcom-ipq806x-usb: disable the clocks if SS
 PHY init fails
Message-ID: <rqdchqixobcmg6arumfsn3ju5ewda4os4vg7kczcxwzobzcw65@7gevlelbxd6y>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23efd6 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=uEQU7mr4WfdglbGvRCAA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfXwTerxifwrIdy
 0LXafQeZTawHQ+pVXGVkfgJTV/PkL5JG5VkkeQOt7dF1hr30r+/N2HN/sBPxUG/YfQLQFEK3U2M
 NdEjBd1I7Tm2KIDH9npQzPy2gl2lx8w=
X-Proofpoint-ORIG-GUID: L64l2IFqloWUXY4ReWdkD1Eq4a_D8-jm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX1Rv+iWy/DdOB
 avXy6nKXmGZjkxvCGM2TpUgR6Jl9k6W7zdtstBUr5JAEfDdXdu++ElNA6v4lUaF0O3MOrOP1gzX
 2FW5K9CM4jNRsH3H3bv0DuFauVVwn4mayqebveTTvxyqjk/Hd6KD++N/cdJtyzODWHtVwdSUB69
 cW7V92R7cjnPLKdtVsG1JRaDVC7zKxg6P2xklM3aAzIexOe0Bicer8st1UMmRsmsUz9vj9l89QU
 Z46NAbajQEXohSCCI1b3eCCCHLyNYGXZgCXcPQVM9PN1UlFBdPIgsdtdRi6+mlFp/hxzzVDzX1J
 M5dqMlZvkqt6Y7zZ3KLqgbnq6+iNZx2VeNsQ6O/BA4BceLJbOqM7lnQYNqqxI/ALX7O6QmwFO55
 5/+P8PURUGrLgdw02DNMDVA7TTAE54tx9d3dhoO7j6O+Bkb+KesErp7thVMa+OAwT6dsUCyNgaJ
 3I+dECVttPfOe8tic5g==
X-Proofpoint-GUID: L64l2IFqloWUXY4ReWdkD1Eq4a_D8-jm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170057

On 26-12-15 19:14:45, Dmitry Baryshkov wrote:
> When accessing the SS PHY control registers times out, the SS PHY init
> returns the error with the reference and XO clocks still enabled. The
> PHY core does not call phy_exit() after a failed phy_init(), so the
> clocks are never disabled again.
> 
> Disable both clocks on the error path.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
