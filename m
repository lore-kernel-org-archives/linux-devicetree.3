Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255437;
	b=J4PO+9w2G1iKE1OQMY8FtIJTobsEKYadJhy2SXC7wQ5Xv4s1eTEeXwnB57UZ/5uE7MtD
	 HPcqeDy//e2J8Y0PwEs74leKMbr/Rz0DrJF8PLxcXcbf89nVPKU7N4QB58aABxRhFNyam
	 d8sZUiozYzt5Sbqn8jCCSgyyRo5yzfGMFRS2fCQNUSClMdwvrCo4bS+1xEm4R8YawmCC0
	 DsY+9hAQDzJV6CW1V6ZGsA5EOcHQ/upI8clFbgTnvxekk1FqwFOH49pKg7NWanasG4b2o
	 hrp62rs+TVsE9jwKnckkfrjFDhV/MS6aGnaSaY2CR/s6071hLWnALhzSwfmUsryNMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
	b=qjStpMBqG0aXd1v7ADXiBb+KThmP4jrpuUXKPsfj/0oJMet4ct58R6puVnJMP+LiQiIs
	 nj2BFdOUjD+mt1napSJGT8/3KaQat2omCHQTaJ68aCDr+SExECA/lSEXGE1XvhM7oIWjU
	 ttogBKyMI0wdHKfTICxP1bWFy/Z+ni26cs34IPW/bQn97cCRBfEDeycoFariVTYjofLYA
	 du4I0bvHoYU5hCNSjhA4aXx4EXW2uXJJyrz1unAHEnxMjdACv2oqdsvSqSvpOGK6OMz0S
	 d/Pmap6LnYeG+BDwuDN0W2MeOWteg5lwdToWGpTv81YaacE/ovj4CqbSJakqaIX+xOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hE+SfB8b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TZb1pp/B";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2B4606A680
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2B4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hE+SfB8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZb1pp/B
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHHKs1079060
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=; b=hE+SfB8baXr6/HD4
	gfP56Ftv4LcDOKqyJjUmkQy7+vqlgHwfQchss0fzsubdYaZmY9A3zTDUfvBFVQo0
	bhjE04I/16XfyRZ2zukoMejhfmxqZZ1R4xDL/m+Pq5pxz8/6bfYZUrWAyC0LeHCR
	nfAq2XQF3bI4sb12f5DDt7U5dWVJwCgCB2JzMLBF/43gjaFrP0qRYANY7lD0Fnkl
	16ijblBdg6faxv2yK3Ps9MFB8ypOSi0jnal0+inIo+q0Oczjgsc5t2bV+xjB++YR
	7eW+UOPzfGJYqNTMjn5d4/dEF9iibAyBzQK3aUq1ck5XnwkbJ05PrhzTozrCRvyl
	a3+2/Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grgmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:37:16 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so67060e0c.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255435; x=1797860235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
        b=TZb1pp/Bj/EKQkzfnQ6ZcNwAFxzN6yhjwqdktf1lc78uN79zjnh/BbgVyV0JquHtJM
         a14TiDrF5b5ZH3Ci0koaVhGLhz7iziWkJIdJqc54t8dc+8fDyAgQ2POfJh0YKXYf/RfP
         yysfGz5DOueCEmZvzACjtegahuChS/HOo27SxD9Dfdq8mjEARLhJrsl/X3F0dVxMtdN/
         TMnxjhmmmhy1GxHMWW5qnz7co077BgMDGSJF4e/qvy9xFrLx98ZA8+2fZGaTBgGdNvK0
         vXZ6cYkjEeP6gJyDz/M2y2OR8VcgqZHxwvE9dY99LRph07yDqFADfnkVeaVqEYWFLI7g
         z7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255435; x=1797860235;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
        b=q3F5PsgMkvhn0ZJWbUVertzqT+d2eyGrhn7acYmXbH0mK5CBF1JRZUOUf6cwl8Qwf9
         TGzo5JAKfhmIsAM6jnSidVL5nXk31as/IBSZUSI/oBuhF0B7VAEpck/70bKCkCsxUyHe
         Nmqv7LsyZ2ilos3CdSVlWuofA4PPEo9KSPmYlYajma2NBtN4jfFjFjG0TmOa1fmycrkS
         vt8tTwTUv+HQ4t5QcmsUzadz19EAmHjoGRtIRHuskd3LvYXCPvnguJtXIuHfgkRtSwpP
         gJz8iT+UIxXxlyzEaVaQ0ghdemzZpqgkaNoZYuFppdEDm9wfOoqS9SnVtFiZEze9Nykq
         +CBg==
X-Forwarded-Encrypted: i=1; AL+hErEV/igQABsJ8uChOFg1C8vFoKFjw5Zu6VGbD5toBVjSF+dwRdAMFbwzldLJgsgw5IkbANPRZFWpAK2m@vger.kernel.org
X-Gm-Message-State: AB4q+uGh9hKuYJMFKHcdw3qlTEi6Aeaj83DlUll+a+g7YOfrBXW86Pl4
	VoCvlx2J2UyIJA90G/9gFgS6D4WC+4TKVCIlMJ2DM4MRPTi3uj0PDs529M+NitCzjtrypqxbKn8
	vnSGLOWjeIL+jFA5NPtOzdYL/Mg++iIYHNgtz+8M3pmSRhB8351mOUG+nmtSnmp6g
X-Gm-Gg: AZFdTZeVKa6W9Y0ya635QvvxWQ9ZJz3V/9oDplPaBDsLin9PLu41UUqp0ST/rUgLx+b
	QLefavwvK4dqKwGFU9Ng59WtwCg1EAT0oRny4nzXPYLWzMFAHnDCre80kbaTKpOD/3ONlAjyk2m
	ymE9TslMFbKeDOURxZ4XUqZQrWaAaEaiuzW5ljNKTIHSxbUR/nsJ67slmwRjWBm+1Cjr8ibgfuw
	YUfCH9MgGbiIjFsmtqfX6SU0ggJodiDPHyfKk9Uxp35GekQNQWkrwPCNGefK0+6irFpr7q3D64V
	LcSHKvml4SXrmBTXIUbcerAmqHZVoOlTjFSTZ/3cnS3qVC495fm10RT/LIBY1UZJk3ypI98dY7b
	kxl82ufagy3OonQEiNYPlZbDUKN/MSwJauV6VP1L1lgeYRkHZypFqwHoNEBiaEZ304DuqBdg=
X-Received: by 2002:a05:6123:420c:20b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f17ca23126mr2538196e0c.3.1797255435308;
        Mon, 14 Dec 2026 05:37:15 -0800 (PST)
X-Received: by 2002:a05:6123:420c:20b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f17ca23126mr2538176e0c.3.1797255434860;
        Mon, 14 Dec 2026 05:37:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f82c4sm175988466b.64.2026.12.14.05.37.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:37:14 -0800 (PST)
Message-ID: <f3aed7aa-57bb-4f54-a795-3e877782fd3c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:37:10 +0100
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
Subject: Re: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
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
 <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfXweS2JctvodN5
 xPSv8AT5gAU1Pd2//IZY239ah8jXay1Sh40BUACsfNaXFAEQWxAAEPDiD1rql7S+q2srLFSUq1Y
 T4SfkzacraGpovOH6UkHSsWdHhlJ+Sav1RdS0ITZOE5NHhFCvQWsJ7x+UDI32oW/5ELrirCsD5i
 hZEw5qtFd2SnRi5X6zb5486u4HWwGK2kmK3uIIlOjC8NTXmDFPS6GVnWH6QlEZHnQHzJ3VzVyeJ
 3IgMV3W8mHAMR2oGaf3AGgKrG1+SUIPz+KEEMfS2VOryUYcXgacBbVjl7NaSTlQXrs26gaMcSKF
 nb2Zr77nM7n5AJ6QuhDQV451yBu5fld/kAVcoqx+F5PeXSgPY+v5xlISy63Tn7OMWM3yv3sost/
 AHwNLxfcdwwEMWfiwsZ0KCe26wiOuNkr3AV/O+bIsYQ9rUE/16m1QL6FT9ZaavXxbZgQy/dUy1E
 8V9rMJtqXzWsx3c6YJw==
X-Proofpoint-GUID: MTxvxLTFC-JKeypuXE3pvKbNDPeqv2C3
X-Proofpoint-ORIG-GUID: MTxvxLTFC-JKeypuXE3pvKbNDPeqv2C3
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1ff10c cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=31mwnNr-BUbX82TZ-F4A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX/2BOrpQ3kQEp
 ZUXhytx9mqT7mfG0mNFMuGv+Z5ODh0yDOPzWxNm+3V1I4yoZ+NpkFkGsDsm4kQa6CpKSCIA6P29
 c0W2lSuEn74Jq5+8TtpgsQE9VG7LWXY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Future Eliza SoC HDMI PHY and HDMI block require certain clock
> operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
> initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
> since SM8750.
> 
> Rework and split the HDMI msm_hdmi_power_on() into smaller steps:
> 
> 1. Leave untouched logic related to runtime PM (power on the domain).
>    This is done only once, guarded by "if (hdmi->power_on) {" condition,
> 
> 2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
>    PHY with new msm_hdmi_phy_init() as it was previously powered down.
>    Currently no-op for all the PHYs,
> 
> 3. Similarly, for every enable prepare and set rate of HDMI pixclock
>    (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
>    later and should happen after the HDMI PHY is initialized (point 2
>    above).
> 
> Commit should have no practical impact on existing devices.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

My LLM suggests the following diff to fix the unbalanced clk
disable after a failed enable:

--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
-	msm_hdmi_phy_powerdown(phy);
-	msm_hdmi_clk_unprepare(bridge);
-	msm_hdmi_phy_deinit(phy);
-
 	if (hdmi->power_on) {
 		hdmi->power_on = false;
+		msm_hdmi_phy_powerdown(phy);
+		msm_hdmi_clk_unprepare(bridge);
+		msm_hdmi_phy_deinit(phy);
+
 		if (hdmi->connector->display_info.is_hdmi)
 			msm_hdmi_audio_update(hdmi);
 		power_off(bridge);

Konrad
