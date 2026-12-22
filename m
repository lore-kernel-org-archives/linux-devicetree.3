Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950746;
	b=gWHmCnFTsnPY1xT2STj+GEmesVZD7O87EAQgOl/INe6sYscuEy4s4/OBblff0HI+h7lF
	 7iwEPUCmcOaTtkQ2Mz3vX3bVSSBO9YUfj5hpC5U8hYD4TW6AOjt5ZuD1J17B4qX1eb0QM
	 T0OqTnQIVckMdMLqNQIVMNtf5jlk0ZJxDo4lN9co3w24eRM9bAI2kGRmXHdr/JULKcdiR
	 oMQNul98hzzJminxctF0Plu9psoO/2BB0CkofCRaXlGhTd6zDj/6yNHpeB3eqMP6QI3Lf
	 o5GzB60GeD6wkfCCrb7rMjxNiMYdpJeCO3pQT5hIkZOe2zJIz2yPHbVpS3SUPqeoKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
	b=eQ47/TZZvl5Tz9/U/noKCkZ43hALtO0cgM00gnumZ1wPkrr/rK7ll0IODPhda10McCzC
	 GBF/pb0gVaJ6PEcZfy5toYqkllu8vKvjI0XvHU8OdcmdHLmgHzkdTbkvUPFxCMYuG/kWr
	 fv4RZ97SZP+2YNeXx1P/7cZ+SnS2IYqzYnuEDwwvp6spMq/JKCm1aB9ty9oP2ccRuxC0b
	 o7iV+oZHJMPuZsafUG1VwFS3Q5TPXtZbu+UQ5jgfQfoZC73+54m9sVIdR3fkzHyLOPT2Z
	 NtRm3oc9yTREiXkm/3kSRkEumn5SbeXN4NmORotoMd1/SpvkRWuKCLII0CBhxANy6yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fvr3cTmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550C3606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550C3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fvr3cTmG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELVDw1773818
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LtZvMTaAH1w1Yzr94NiTasUX
	AxOp49LWoH0evL8B3fs=; b=dSKajSAkE1yV3ZncSKDw4OSABYyFLQmmoBAitG1v
	yXd2yTMhOD0TepKeDCRZQXSyF/Zw1UVmWJA+5wdU1SOBpgRWT+Eg9dGANm6qXBah
	hFa9nwdSxhTBiorBLLlXtNbq2a/5d+XECeoSaEYELyzpDRYZkz5RQpQnpWuP7S/1
	atcVZg104bOPVceGytga4zQkihyv304n5LqGSWCsT9ZBP6Vr9ZnLaRrtq7BBAvoq
	ufsT8gACd20dcq03j+ekQ1S5EwC5/gnC4Nkw+CzSLfQJgFeH8m+Hg84hW9AwzLvr
	5CBwFd6cCdUM8WrkgiZVsvVZAeb8Jd8+u/rlwAXTthc4Gw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqr4ft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:45:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso126024285a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797950744; x=1798555544; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=Fvr3cTmG+M+p6eJgSht+YiSbJgldarir01dPQttWHB7eRrckTSKUa1zeYLVpHewu0M
         1X4pm5byXnrdvMMkZ89gIU1g7e7z5d6yh7qAEM7LmvbCLmw2wLw66OX8fqUYMUVs38Ry
         kvMH8Qi76YMDqVnYTjhNyBKGKjq9rVW4ALku3UK2fe7as2BhnNVDVymR0p30XROZ4Osu
         Zzx65KHofbVQs3o5sD9Zhnt/lsh/73NRqnB9vyS726d0KI7EMtmDzPWGBQVdS0CaH+SG
         73SO4AcP1jmW0tqy+9RT0VzCRCvecd50GUrgIRa0vk9QCE8PeeskSrJVdfYo1C+B1+Fm
         ua5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950744; x=1798555544;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=IrTHfn5NHcEECPzwzxDwPAh6BLgW4AvIRnT369nGFbI7leBq9/v2Cs05pGq13hobFk
         y7BcTAz6KfMoQV1cj3ReU7i++seN+waotzdlMHJ+Pr9NP1nGOvNghrQF4r6lxr3hpaIn
         aWCp1y/VSUSx3CrXT+qODwBF0duwp6Fgb/XQdCkblK+Moozd3uyYO9aVX43w4PqhwNsC
         /U+NfTDbwKZWrQfijjtSt3g5wKES6zCjewMseBUPSvWR1jsrQsta7kwK0i2Vfu+PnfPI
         mRUTNUfqJ4V1lzIKjbyMI20/ePMH0R6WpselbUSDHKdFYdKpWmc1ARY6lbwo0NU4ubxN
         6foQ==
X-Forwarded-Encrypted: i=1; AL+hErEMjp2ecUw0e1s7ekT/L7kBBi2N8YllcCxv0J8hRuK3JBAgfsXo/4anFTUx2S0+Aq0KYQW4Rf4TD71Z@vger.kernel.org
X-Gm-Message-State: AB4q+uFspaTc7nxTvwH/MGIvW5WlY9q/aasP9CeqIcv663jFm6hFwXSO
	K/908gqIIItmG53aDCkvqWrT4Rr0t9Cucy6fCQC9Wgzq9Dwkn/cXSfwJzQN0l0t6BT4bb1yVTVI
	sgdm/3r7FzrNovAxyYI8/N+o5CRlC+HMuKYvkTE/urn4qpFeVZMwrpfGk3UO+DHf8
X-Gm-Gg: AZFdTZemZl51Sl8w4Yq3OWjmJzxUbMCDuCAFf6Q9KW3K/bFV4qrN+p1Jbk2O0ywdChI
	vIfdq4QsJ1EHxNLfeLu9ZG7T7xBFWdE1V3Esmacew+zvO4x07o9FbhlZjURIZoB1yBbyAYG7Dw4
	hsNKjpcrSx6tLiO87I/W5GXL1SQ5FeEoBfQMR8rqoGU3hEzGBoRuphuG9Z8UnloCCRitz+P60BG
	gZfoSXsu3YapVpNedh8VeEx/+eLu1JNjCqFPl1YiKXU5YHFjwC/fOJ1Cc0CK52ZoXLhNrotcRsi
	STJklgfD9BIPYKhrRRk6GX67aWAZSrWbl7nrVN7dz5tZI/K9GHMP+dXkFjqy81j1se0qbxZ7gc7
	MPZfqgTCz8lhoQtSqZxWxeJDagP+SOmapXk4pihAGTYi7PYcVQGapTDHMuYhgb1rbinflNix+dF
	ASYPQZ5Pwnp4YweezeeKY3gG+QNNb5x25eEGKY+9mDfh5XB4VYFybR3Hy6xc42iWn4djXMymNZ
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424298185a.14.1797950743478;
        Tue, 22 Dec 2026 06:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424291185a.14.1797950742986;
        Tue, 22 Dec 2026 06:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a5b6sm2105501e87.73.2026.12.22.06.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:45:41 -0800 (PST)
Date: Tue, 22 Dec 2026 16:45:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
Message-ID: <jv5lreg3r2t33uw35aneojnid6vuh4hmtwz7hp6ekpyqfm6td4@jvz7oc76zdp2>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
X-Proofpoint-GUID: gCEm_f2tOGhn1SlcoFYk2E-RVoS1B7WL
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2a8d18 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=V7AilBcXzoWRsOkWEVQA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: gCEm_f2tOGhn1SlcoFYk2E-RVoS1B7WL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX3wsUZJVdynE0
 RjuF/W5PASu48m3WeCcHN+JTvBdTJQI6RqJNXjMZPoj97ErD2tl1GdX6yIlCWKAcC7XrYGeGelX
 LzFrnk3d+5/S9wTVgkLg+eWIon/Uy/s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX8tKk2+L06Yqt
 KPUmLj2uzVSrsoJcgiIxT0GQwVOlzY2Wp5YfHLnFAnSO1bdT9n5nD3I4w8C+6RpZGuxm2BvYf81
 6P+yK8f/uB+ScMjxFQ1l5bsoYCSbucKZb6ixCrXVFPEL+hwsiRku/ldCyS4ESXZS+uVLuU1piKP
 xDPqxlziiY2P58zBNkNNtqo0mmO5F0ewEMVspG2k7ji/aGMxkurOzs+HrUGbiEPZ565Rq72LEMK
 fFndGPCCtHUcpNrEctakWB0yX/XPOEjL/ePf34gHfCwRvKSA2246pb4UDPgR7XSbnZncLYF7XDB
 MZbawQwxE+o7r11EdE8x6cdHIIFlfWw9WaOS6mgaU0WyLobk5h+x3EkN61JeYxK2GNXwBqn0vLE
 vNCixUr1eycJVc9MKIpLz1diV1+M5bxOqJXDyNMT5UebSCh+stPiUr+rqerEGjk6sb0DBgJ/Gze
 C+wu3gDIV97pkI5jWXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220042

On Tue, Dec 22, 2026 at 03:32:17PM +0100, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
