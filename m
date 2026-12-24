Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121209;
	b=syn504b1pyqZkIdgufyZYjejUxzIEJdl7aNJ1mqBLWpn57RDljgfZ5w8yI6gziASKcsF
	 Uh268cFQrw4gXsR6lZm1SS0M/Y4tZGAdVSPihQjEZ+iWD3r5pcBJ2psi0z3wu7v+HCTs4
	 qCzR1fYIuK9w4xrZeFkzo/robiv83bFv6wq1lU7DAHYR49m83ifp76Ugw2r9+3M4pFLGg
	 eQsxGSbK1yp8YX8m24vZqNY4Wh/qJOTXH0VLoLobMnZMLqifzGNp+FztTvuRVIpcTIZaa
	 bDT8SaNn9F8nWGqYyk6VBRu9RIMYWWpEloNIS3reCsPyG4jG2NI7Irgpj32sHLpg2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
	b=bSv072qvk59uxHDdhcPN1ZaKlff7SD5IFUJm91GMBytnlSlxopYOxnnjhvuMgUGAJwSr
	 /a6AOE3253Mlr2or+dM0uI9CpYaLhEUWiyMN1plfLyyt2pzbSsiq+bmFD/tMklzUP8hsc
	 2feDd+BF84xOStTdHrK1WjLReAcXNhI9zWAsXBAZeuU8A/1En03+NxypiPvA96WJQ2foV
	 /ctmVZ2wPW4tHS8WW0U03XsdBnRFjI097OVsJ8yB9krJB4/2kGha0C4vUs8o6Qx++BPgm
	 h7QNvcLA+Vqqf3l25r5sPoqb2mrc0jD+apJ8QY5AIyrUkCYa4qBZKgs87VIrfZrvzNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4Fx2a5j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG+Rt+no;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB2C606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4Fx2a5j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG+Rt+no
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3vC43777043
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:06:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gBIcyP72NX0TO9gfeyq4znkw
	2lxdVNf3PvCO7zQ8efM=; b=I4Fx2a5jz7toch5/XWgXRh7Ds+u9V3kUJYXo0l0c
	G473LTgPez1i5mN4AxLcMU0QgL8XbcBpFtUMYFvWCOZeh5eJI3JbrKINDI/A5u3o
	sIwYyTpJrop5KdFqymEAsNPvnLF3Gz3ZQpJkxlIK1nEmXxiWL7gMcAs0f9DD98bs
	LnLQqI50WG4KyIGFqYZH7iDI/aA4riGt1nwIAkDAHtV7KzkFfSbl5Hc7eUoA6qV8
	6mF3sW2tg/l64imzJNNZs4iF3rRh2XNz9wRqF4pDobmDcMlbWg/HroBaYyn5ndly
	HpI3I+Pf4QEm6/hg9ZMRusfXEBiJat+XGY8FUzbRQR7+6g==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bvg05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:06:48 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd84a47263so228062137.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121207; x=1798726007; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
        b=MG+Rt+nou8e+JjI9SKeCc/UBieD3HIyWZKozpIeZJexAlYxuufEfRnkTFDKAB1zRVc
         01XPHoYzTlaVF6AIml68blfDyHBO4XQlni+CDvDS1HrfI9PsPgza7f9rMoklw6DCWUf0
         yZr085wu15q5MVx5AQ30gP94pUPSNS9OkKsll4OXtoP1yeF716zEhrvreAMr9fdI3C0k
         WMxqmEZHWhL4HUr4lDaem9pP4gMmoYOLk4m5ho6o1rJVxEeDookNHhJEThKBAN4Leop5
         oLRF0GHQeuyjFKjL+fWPspwq7H9spPbT2WjQpcI/DMnq4A/iWUJkBo4nGblDBq4igN+R
         2q4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121207; x=1798726007;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
        b=kmOBG5OBK26gHOt3OkXEuZLs7cnB95UFK+rnPnZ9Tu43ttEjg1cUm/2BYJ/RKp+mqu
         hvDe5MSXUYq7YbsV5asewUv2HEF5VS5hpgf26DhEXYZfX1Hb+X5pnh16gxFaZZkm2ouR
         I7pzLxrVfmArJX8hSQ0rgePmhxY9IpXyUVP38bM6XoQ/jzAQF7SEsWkU5kLb6uxn/dZ1
         vL5My1ghooXyJ4618uFnafCX67t4DokUw04KckwLrE5nuZ0NUxmYUpn7U2cpM7AvqxN/
         1fbm5q2sMeVjeAnA/0yMZvQn3xwcw5dmgpr2H8OG8v6Q6jT2r34sDSU+Fcw2Jqgsvain
         4ptA==
X-Forwarded-Encrypted: i=1; AL+hErHNIg+vMCwoa6TeApfgi0Kd/vMVRrc3QOfK62+4lxTdhI1YT4inE5/fZal7I9IYDF1wJzeYEwqEajp7@vger.kernel.org
X-Gm-Message-State: AB4q+uGzq+j/6bzRm47V87m3eSYlC/QUQPbG2j9R1ZMquT9OJNqldIT4
	J6C0PIdDauueEVOenW4XjTuMQQc8yUjOX6ltR/vPCB+4etXkFHuZFBXPfwk02PqTPTsSCCLvkaP
	pBRiwu1J0ZM35CuAByzovlmx7gmpRp6wufOAeXHKkqAiLIslH5Ue0Vt9as4062VMg
X-Gm-Gg: AZFdTZdtj/sGjrTrIy7kJT/Jx2cXLNzvqR/RmaobN3TATZFyLbCmFFAn81p75/4A9lA
	OLL1vHbxekuslEVqht/3h4wVgQo24EhaDc6Rgv27cbp/22qTSf5VMOx6qT6IWqsdiDmKpHGHD02
	PnHC4fmX88xoGF406KSWd+AxJn9S3gv4RMnCHsPinhuD4OvKTihIk9WVmpsoC/Ny1FsbjZjxy2u
	Tqb0twwYePHbPCdT7uVl2lpdusQk5/34EpSkSTVkahxSV5sCIbwvWkW12ndk+rEsB+ubeTlyLqh
	wL4hBP+STV0/hrWSy0Skr1W2GPu3JDte90P0t/B5qIT5p2Sh8ffzHwJnyNZpbyZh5LLdaBn50yj
	TA4/6JUPohXbleRmMS8IdUpOoS2Gt9DMG3UdM/SM5FRpxRBiFeZVFUMZWTSlhwxq1M4g3vYCDaH
	IZ
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7ddc0063e4emr3045735137.34.1798121206754;
        Thu, 24 Dec 2026 06:06:46 -0800 (PST)
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7ddc0063e4emr3045682137.34.1798121206115;
        Thu, 24 Dec 2026 06:06:46 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm357421235e9.12.2026.12.24.06.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:06:45 -0800 (PST)
Date: Thu, 24 Dec 2026 16:06:43 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
Message-ID: <jkfpgse4vdjt6d7h7fd4r6spfube4o5jctxwcl5ogqovp4njnl@gp6xw7qj53mn>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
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
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 9eoYLsJguZ4cZY3cZxrALoFYQkWSzpI_
X-Proofpoint-GUID: 9eoYLsJguZ4cZY3cZxrALoFYQkWSzpI_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX+OQ64BNUuy2K
 9SC5m51gB0dTOqWvAz7j/Oet81Q3qUEpezbWKUj6Ey5qu3pVmGXGGYZEsK/mpCOxyMRu9jv4jVR
 MKEc/puy1ctaDr0Vre9cbVPln8FIVSc=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2d26f8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=UqJ42D1saUgdTbx3S3sA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX5spUvj3EnWpF
 IULS2/pymF5TMXih2FNxysOxWilYOKgss4QdB0nevRnXuUWU21I7GwfNRXEtwp6A9x09JV28gCF
 kmCkcZ7y57N3rBMSo6p2lfMp8X14gXewZ7BdeSKMkYacZ8+P9RncPQuWj4W7tpM9NHYVDzM2Dwb
 YdZAmozaTJDp1MKCI02beSRvYfdTWNlbDVbsE+I5EjvtsafkvL15fNRTNiQGZ/rmGAOMZN9v5ub
 m2Z4XhBZrKCXThbhTWggytweg8GbaUXDg8Gt89yp/pyYfV8MhzkU7vONJ6uTRQsKTgk8yz/InHP
 Nr96zAtfr+Zi1X4idhjgYy876X1NqZ/bmL/jGshxBFDEPj8CBxZh5wgAFTGCilXVLq1ASTmnJDf
 HW5pAur7VgIosrF+HD2b55whtAsoyUMZnkkLzoBlGpm4xPBSPv++vE1tyydxEwPtzA3xklbVgiz
 A1EYu93gvE3QlKt6+Dg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-21 15:03:33, Krzysztof Kozlowski wrote:
> Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
> PHY (new Synopsys-based block).
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 97 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 4a125ef386c0..7e3687fb6a14 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi

[...]

> @@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
>  				 <0>,
>  				 <0>, /* dp3 */
>  				 <0>,
> -				 <0>; /* HDMI phy */
> +				 <&mdss_hdmi_phy>; /* HDMI phy */

You can drop the comment here. It is rather useless.

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
