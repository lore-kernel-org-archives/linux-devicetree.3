Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417793;
	b=wUN5gZcIRGaN3WOOgLkyZFIPBk6aCYvqvfKOy3RvN+rlzaWqP5H/UUkmJ6zTcrqECFOl
	 3pdRhvwVvQI0akPZS/kvTAuDD9foRNeHZjIgfFnTMvT2vb659h87E6JNYTK3V+iTUNiiS
	 ohahSF8Bs1Mhj3NTVJJdVqYP84O3eLPNQGDNMVoCMqPvAi4FOeBjOYrINKd6fPs+zWuPb
	 rpqCQy0K9v5TCHfRLGJLBqllsggKyUi+tZQ+TCBOixlK36innCAjGFnnib4r5QVRA4f3r
	 c0wFmftu6H8h3vQY8n+5kIrUNB1jubA9DfmEXmce8973rBfjtKk6vfv1RapL/KI/+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
	b=zrOyN/tExAh9TOE9lO0LgvO45xMqiA2MnotQSYUN6ADGLJkSlzQbgjBB+/vkUCHoN1eb
	 YPg2IJVM7GRZbC7sUgMG3SVCbThl2sCEq2q1qgN+VTp7gKUAUQgylD8lXe/D6tJNFJ0xh
	 aytOQ8SoDOdjXa8WHYxOtE8udItU7g9gkh0UUvFckYrHCyhE0bhpia14eQFK7Sqiuhg2x
	 tFWZU4x0h8iXnRxMa0OX2icWkDsoh4b+uhQx+RfmfeWHqs5mV6Kp0sGSFJe9YSbCarVnz
	 lBhcWYFKFJ+UODT2KC/ss1R5qWmpTy7B+afNF3SmFMUT2mGe4YsCEDfq/QYHFmzvHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYLTssuE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBUekLc8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05E7606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05E7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYLTssuE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBUekLc8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qIG6009249
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:43:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=; b=ZYLTssuErVi9eDqS
	1W96CYZhBLOZ1W9J7WWGYXvIgH6N8kSN5ku7vqzX65JE/MYr2NPQTMkqVPXxrOvv
	Orp7NR4nmzp8apAFxTPr3igVT55e5J4fG6I4XtyggH04sEwylcObi2WfP24KkAJg
	fhkZEyC96F4wpcw+lD+5mWb28x8xASnObLqH+wwxDQ+GoaFPsUAvFcuGP2J6uPA1
	lwUPm82Y1AINsYOOQ0zgDZPzcsIAo4GlgdBGNUB+MOYX6HYNqe9jMmOiw4YUs56S
	QyVV1IO9ACI77IwBFVloTlwV/kkb55xRGebKy4NhlDTV11oL3GA75kPucVFtfBsn
	EOHG/g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0g8wn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:43:11 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2436741cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417791; x=1798022591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
        b=TBUekLc8IHAjw/xwfEDrO8j7u3WNWealW+1SwJJ7XqkMjHXuQzVs3mMHyoMHXfr9Kx
         tjeCw9tQEdUvCPp8q0TU8vG/ajDEQbvsPv8dSiPTxqIV6lOJRaIe2v2bsiGDI7Fw0f7I
         3CivCqqkLS7T6ubNlfVd3zVZVMT9hflbcC1JsFhQ2lB6Kr12BdBrAoFda1NHhFT397lS
         P7ujD3cqa/liZhbGkk5dx+f6hQMhpwunUnN+U26Tu6ronQsYLxCYINNCvRwO+1vx7qoT
         AChx6gnri1UzEY8BRNTRuDbPOQ/vwePeEyxOrbiY8Czn/BuB0Jn+SloMHVmHPeJOoZbF
         bbWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417791; x=1798022591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
        b=X+smdKYtCs85IG075COiMA84DgYU8v6C7E5TA2PRUJBaUXND8RkpKSJe0bRC76XicF
         XDFtjBrhDSx1w/MsOTEtYB31gKkcM9H4jY5ZOB4lhUkOFS6BandsS4YhrYZiecUiHBdC
         yWu4N/Kl4p5lWw69gmzcgOMUXIfUUeXMjeYyi6Bd9b25BIDnVRqrZpnWYsQY1NKu9rDR
         kJKdmyydyFlH5AemY9Bu1LBMj3qxoSKBgLBB/wSZc+xQfKCwaN3AM6n+X6XozdkS6XRr
         3HxVT1Bd5gWBhXzfLEe32HWf01b8qjRncZ8IC04hAWiDZD2DqSB+3H6OXPUBQBifrogF
         nIAQ==
X-Forwarded-Encrypted: i=1; AL+hErHCFvVBJ843huzwvb7KGB+VV7upFAiRoqC15+EPhmenFrUhsdECaCP7IrAy8L7ndCE3Fqoe/60RnZkT@vger.kernel.org
X-Gm-Message-State: AB4q+uFi2wLeWbA/HoMvGGddSWh3RKTesJ0p5a9OOryqe3m5Uh2yAq5/
	tvVgVTp8jmo5yIXFFD1+VHMpomCzfUMPWQRsWnyElM7PCJlGVq660r8xL2phDZ3OOC0esvV2mEU
	snxgTgqpZL35TVD+FYElXzQw/Y8HrzIe+s7ElG4fCGaD/pgTDaJWb5wXpXDv1LoxU
X-Gm-Gg: AZFdTZcuK4lTtuizJ/4YkIddeuBsljYvmoMCgHZG55d5v61A7CkVOtu+dZgzHq49pXo
	cYVOVHi4UdniOFndG3HYfvXcSBN9wqcvMCSM96yS3BcxssZxi/NlTGg8rnoLJcTmNn0TcRvrLGV
	G+maRN8FrdR95Up1D8SgfXuddwBqwW9ZMUFbl09OYhm2Hd3g3birg0xnKCj8jn9bhZCfFfZ9aZr
	LAz7bDe5UOyNWcfpXYn0b3iG/SxfDAw8vs0sF8gtwgDO4pR0LG/9dpObcojnOTGe8pRCPmJ4FQL
	1y0we4SHCoVoX7eUeRNWz/qWt38tmPkC4SWxQxfvm5qZt5bPS7zwFcfODaVuAM8AZ0vp6j2eJlR
	3JjH7b8WxMpyx5V/o6SAl2SEVFyz5RJkm38vJt/+QFEf94EWVaesQLGGI6U4GIhMCHJzyQX5CR/
	qInmOucw==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr52156011cf.5.1797417790935;
        Wed, 16 Dec 2026 02:43:10 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr52155641cf.5.1797417790427;
        Wed, 16 Dec 2026 02:43:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm66360166b.26.2026.12.16.02.43.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:43:09 -0800 (PST)
Message-ID: <a75eac9c-32f7-4b03-86a3-e508dd4c0042@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:43:05 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI
 PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        linux-phy@lists.infradead.org, jonathan@marek.ca, lumag@kernel.org,
        freedreno@lists.freedesktop.org, robin.clark@oss.qualcomm.com,
        dri-devel@lists.freedesktop.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-4-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216103243.345527-4-admin@mswin.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: f9RO0xwNQJsL4tTtJ-aCM0gtxgEFOuZn
X-Proofpoint-GUID: f9RO0xwNQJsL4tTtJ-aCM0gtxgEFOuZn
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b226b3f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=-U8I2oWEAAAA:20 a=EUspDBNiAAAA:8 a=C08z1z3bs4AeFZs7KPIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX3VM9/JXgwqlM
 Idq46IaVgT5ttyP95+sKdI11KEcZGqLcgKica/PO7mdsbAHQR/czrmH4X/Ua09LBxziQUDL4xGb
 Zux8QIU74yIrKGLyLCNW1jXp1E66K3E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX56vKeXYzHgHk
 PjLHboGb4rPQhNr07KSK7qeOU/HXxH5NUc8IxjVnH/X6gp66LRPbA9gcY4hiaHjYI1Z2De4/T/r
 ByB4531zBnUSVV/p3/m0wFJ2CcmqvfGhmth/AXkd6HNBgA6x7R7PmJZCNicE5AZkm/sOBQYlgn8
 GyS9HlZH1vwMPZakkGqrIWD4aY5UXdaYuT+b5pCPzYEzwNHF/cRzjvP3mM5GEwheNjCNf2oqKge
 Ow/8dAjEWoYSNqWZp0NZbo1ESOCtt1sREuk56/n5zfYqUvp2REHuF+4ov91BwKL0vJ+MeiLSTbJ
 RRsViMOSMBmfSFz9fA3B0irEGIeuUPTgb0tZYvMMFQi9jah9NOAy/QsvsyYRLBerGBm2AjbWsYr
 232/rAlpfSyCunHv4CMf6kDrqp/+WwcTKZdByJvjaaUi01DlaHrqOrGMOfJDC0IVHyFREwQGWtj
 95rqe2IZZDHHK6uKR6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042

On 12/16/26 11:32 AM, Roman Linev wrote:
> Both SC8180X DSI PHYs are v4.0, as described in the downstream
> SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
> the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
> MateBook E Go LTE this leaves the panel displaying noise even though
> both DSI hosts bind and the CRTC is active.
> 
> Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
> for both PHYs. The SM8150 v4.0 settings restore readable output at
> 1600x2560 at 60 Hz.
> 
> Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
