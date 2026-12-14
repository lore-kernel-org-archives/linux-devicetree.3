Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255657;
	b=rheXGJNzcgpD+hFAePKKmrlQz7mCkUJZVklBhOTBkCJgnAFJZMyeGuiNlL+j0tWh2Iml
	 oce72MOUmHsbsnEGhDYSYUSAYzjn5JfrxxEGgI/1xKnIQkn3jESOblydP+JDmt3xsGGwf
	 A+EPYytzbdB2FLk5Bfd+O895P9AshOQkBwYdVEf5ygeudMty1kyaWR1NLyEYPUgULDtOZ
	 q0bjqUsv5vycL1maGtn3+Evevh6t3azv46ouL8fswnbGS0JmU/7iafQYnAH8smLmadw4D
	 pjAo7ql2h/q6lTYJKCYAMGbI4V9qYRUgGzqb7tkJBU1cjc83+DPQ9DyNvRj3f6g3GOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
	b=cc60782BtURp3dVG1JZBf7aY+xj4g3jdEjVdulRvqsGlLas1zKpQvEVLclLpNFAVsoSm
	 rPGg618yWGqLlhnYTpgAxQOMcTf0uZajcGT2dfTjYNTsSFVI4waQPSX7X+Qf/DiobK2Fq
	 aBNCfnBMhoIR+3KPcbQ3DcJO/mPFFeW2oIGDsSDq2LgXxaNDM18Fb2eFDK987xDw6Zl8R
	 Jx0tsO1B17+I3MattFwrtCVhw/vJdvUQF7CxYTmdUB7mv+V22H/5jsxuH/YiVW8dIBE8D
	 6eLlPuEcr3QqhO0K6NgFHW1UXigk8jK36uEZZuevKUsrnP6UBCBVLsiEnxL/S6yuo7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+EGLfwk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/LjflBA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34779606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34779606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+EGLfwk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/LjflBA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLFE3927305
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:40:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=; b=C+EGLfwkaY1eu+CU
	nFn8S0ayNtuAJ26+zWrf/nMZIso01n8yyVi58papGzBgPmTSOl8p9TefdKmg9nmx
	o6913hsYbRTq5b3v64iWuYR7mtCUlys4e5ivhV1B5EwLNQf+tNVzVOXtnhMY7coP
	NBGuBDaUo6PpEUXC0zKp7KCUXDdHJetz3TP9rULtYl67KoCe2An6W3gAY2NeIggc
	4B3FuuOX+DIOTtwVp3sMudPGYv9guWumYKPnzYP3PgcxOyEV8wAPT7/my5jEumTs
	kDDJzDSWvjqLFNWJ6zAIGzOB2ccHaOkQP3qfpZ/0PYYbhFXp3pi2sg6Evn2lNLRo
	zy1pSg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgpnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:40:56 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so77176e0c.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255655; x=1797860455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
        b=A/LjflBAT+dns5ebeflZz7z+41yOSNQd0WC9pcSEbGk6l6tIaWjnEHs8cw5BinKtgm
         Ohq19QQsqco6+IZD1/FP0MILsJrj72asMnuaEMhmR/fodrE9O8JdfFKZrjxHV+oNj5Do
         4WVFUzebwv/a2DwUPnTT26NwJfPb3rVjQBBQVUVkBHHja+/YJiDQOlZqe75Dy7O9eWu7
         Bhf2Rv6Cc5WwqK6dKI/s0K0AWrt9K1jdGSfrbSSQL1jslNMn9LQy7XG47Ch3zzVw8W7g
         1dq8r05DC4w0TvjZ4F9/k/4Fn/4gMQy6uWyZ05cQfglpN1OE3rF9eynqrHANsMjrDxTQ
         0CmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255655; x=1797860455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
        b=cE0vuL6YDHGthl6VQ06xHSxy/yknNsDYmFPRnmAgGwrXJPi2eHknXIeRDytME77m38
         0ueGs/Jt6kIOOSMf0OL8zX1XEAGFSbFVZ+/wCtUtCZnepqHrz88Xld54xSsbxP3Ti9GN
         znwdjmuopVBmWhUDoJ6+phckwVFgXBdDGLZVXQNugEjYETUZKKSFey7i/7Csb8gfuzm0
         T1ISxx1d0slLstCN2YsSAo62xy2BDYxKl35cTi/nFBzuVBL0XPCjEEdLLcMAXAcQ3AY2
         pK0mNqzjQFuXARWieZPlgCvJ3fmJkDgoROaBCvJU/aTE/31wmnhUdyjfK718BKdIxkhF
         xQKg==
X-Forwarded-Encrypted: i=1; AL+hErFUbMVW5JznGI+o+/zN2yBIB32rMyWk8NpK/fU2/UHt6OtQxJoPoVeiK6PqyMGig3SqFgcgcrRqKHD9@vger.kernel.org
X-Gm-Message-State: AB4q+uH/jc9F/syWPxL3s946I1rJdybjIdkW7wCUZt91iLKJziH5Zhki
	9brsJMPlzGOuEEe2z7y6JJRRXO1TE/N8kmb2luMYQ2da7pjxFH63ktr0IKMzwJNnhgXb8TJvY+F
	enb4GVXn95QgpEw4urdZdDMzQTrJ75QcCOrO5SENhW3XRAnM6hpwoXRPvGJoNFI6u
X-Gm-Gg: AZFdTZdt70wzsLmOjn5ChjoukJabhuZ84zLfLNERLFEzlC/1uFlPRTahnWG2N8gkMhE
	AycpmyTNtGW6LdBn7UX89YrUWWNI05CbvKh46HbB5iE+maJBwrwZ0cjAKFTbeDoTFZzFoRnr47I
	a9+V4p1DoRtEyse5MMeOpapmMm1xlebSTG5i1/XCQk15RspoWpX1zeTjkTMVzzzULdJ97RG/ZKm
	gbntBiux5l8lPetA0pgSr0Bu6r9bVk9WngikJW7TVHM1oCuqdlaHPu3xdrn44nhbUOhScV9P2sJ
	OacLoH631m66H2FguchK6MGApIenbRDmR+SfWSGPHFYF+xQWizpBLILWd2LW7WUTNYCq7GcZP6N
	i4B2UlAdaytBTN2SxcfwX430ZeJDoMgYXtoQn0OOTYJ0YIyodBRaCPe45f9Sk/Gutp64VBMs=
X-Received: by 2002:a05:6123:5d8:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f17c83eb2emr3181427e0c.1.1797255655064;
        Mon, 14 Dec 2026 05:40:55 -0800 (PST)
X-Received: by 2002:a05:6123:5d8:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f17c83eb2emr3181387e0c.1.1797255654542;
        Mon, 14 Dec 2026 05:40:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f864asm178409466b.65.2026.12.14.05.40.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:40:53 -0800 (PST)
Message-ID: <9d778a65-4e7f-4a75-877c-05147196a117@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:40:49 +0100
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
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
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
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -z-4Elqhp4pGupc7iuL8LsHk9uM8-fUP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NCBTYWx0ZWRfX7m72nXx0o4oi
 md39EXPltzGNBZX40zHlwtgblTF/rbFBqwCUCtALsgM30S+gf+NLOuBRgJ8SRHTUlrjSbYbmZ8W
 eISLZMgrfDU4kdp7Qhuk3DDumF7nr0avem8gcnJ4JX3ofA1MZpxkW1b4FukFv2AIgydqpIBYYqg
 MMB/b4wo2yxA693IbJUuEVRR0dMdzOGYnlP4mfEvsCjeQ3QEUR9fGEsAzVXT9gsMbYfpgXeTnuP
 sdswYv/Dllzv9V+RpkGDF7vrMXPLaxFU1ZpT7/Uw9ha3cmvmP5H7KqK7i39cPdcH0QWUupx7kjb
 0tSE2mYEzpJtJPULvPs3iaCtnxhu0/nBvc6N3EVk6VF8JBSIA/mnZ7XykYud4EiYP4Cf4FsFzik
 d3eveZlPw3Fd337E427X2pUK+RIM6wwns+8xMUmwklZLiPvFu59xNFwQ0X8Rzfuc0ukTf6ZcPCo
 QlUFKg00Ef0MYmiE6Tg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1ff1e8 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lDNFIr9-XEEE9IdrTwoA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: -z-4Elqhp4pGupc7iuL8LsHk9uM8-fUP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NCBTYWx0ZWRfXyIbqE3yZGLeO
 58mW5dmzWz8twlmonsgyDz5ECEvQXzApHhQ9/eCCfb0g2lQly+7bVNSGVViCE1zbTuzMlwq+Vcw
 kCGUIWoxIt7MWfvg+lafc0Cmemo9fao=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140054

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC with DPU v12.4 comes with HDMI on INTF_11 with
> additional INTR registers.  The device clocks look different comparing
> to last variant of HDMI from MSM8998.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

[...]


> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> @@ -206,6 +206,21 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
>  		MDP_INTF_REV_7xxx_INTR_EN(8),
>  		MDP_INTF_REV_7xxx_INTR_STATUS(8)
>  	},
> +	[MDP_INTF9_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
> +		MDP_INTF_REV_7xxx_INTR_EN(9),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(9)
> +	},
> +	[MDP_INTF10_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
> +		MDP_INTF_REV_7xxx_INTR_EN(10),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(10)
> +	},
> +	[MDP_INTF11_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(11),
> +		MDP_INTF_REV_7xxx_INTR_EN(11),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(11)
> +	},

cf. https://lore.kernel.org/linux-arm-msm/112c78cd-68ea-44f9-8e6d-1523c889be9f@oss.qualcomm.com/

Konrad
