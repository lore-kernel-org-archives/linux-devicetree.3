Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426252;
	b=04IaYVSydQ2e/pCfjE9TmhwNuqCcvvf0MtOyuZpSN3D3lWsukhl+aGrTA+pFjHraUYiR
	 3GkxMG4OZ3fgb1u4KVmmrUstM5relxJ9bljIF7mwM0O2DAHNhZ8tMS66jNQcCWcbbgMwz
	 PE0leCBh9XD2Wzz/5ivsVuktwhVFi8l/LUhEEpqsebedoS8nn7G2Mit1Y2uED9NbC8ol1
	 oRtf2OagDbRzW6l9AmU/N+lfhUoSa86QCjRLhl5JcbEzXq0LQT5xqOjeDj9PN/ySfey0R
	 S0emZMXBhtIfpVPfSc7xutgClkIeoYNwUhdVPjnaP07A2M7hCm+TKvYyuWOTXGaPn0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i5MzWzzeIjHl6SPPnBpGFG6gtldLsiFnCq/GAlaeZxk=;
	b=3SoJm4N0m3hx2eW6OVsq+WJ9Z9hiGsYaqGIcn4Yfk+ivV6eU3c1pOf3fuOMzQaxlOVbv
	 rJ+rnmoTUhwi3HLU4vxmQknfkgaNzTmEUBHjLOqb7NcOgNLE19aoKorZEYIueGnAvSv8U
	 Q+OQbAKVkHvJiOPOwCwuiR9+zCzfNMnCthCXHa/Cuf4RDx6qtv6ILL875Ai+zI9aP6nMH
	 X+DtWDnm/2wNkD2asQp17CHBrz9IwI3CRFo5Dfs/KnmCCyGUiGKvX6gWBFx+rsKOBueM+
	 eYvjdesTjaJTwhz1pv26lXJZrM82IblzJ+8lbPHGWc6PhjTID1gTuLQBGAM1+RLM+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IouD2w8d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyGUjmb5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A237606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A237606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IouD2w8d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyGUjmb5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbOCI2030893
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i5MzWzzeIjHl6SPPnBpGFG6gtldLsiFnCq/GAlaeZxk=; b=IouD2w8dXf2e1Pjc
	8dm7DgjBiG2vXj1zEd6xxCkJIGc5mCDZBF/8RcmZdP3ltIQVkAmYcrXYgrOauA+w
	meRXiii8pjVGsHnDCIiZq/D/OfPeIcxfbq999Q+VTA3cFOe9fjDgy+E3HrZ7NEG4
	Y3QRrHgCkvWNnUn5G/DwY/oQgR/hHr/oIUJqAQw81/Po0YEPZroGdysy1S9hPqLh
	xbMhKTqrxxYeZQNRMQTfNcglnMvTO7+SZ5tghIZUB0NjjKyQEHm+qQtp3GW9j0tW
	Q53U7UHMQkZVPM0v4TX8hnUFC+aqOvOdeAnjtoiKKRDO9UkqloRD6aLpO8+2+Q/s
	PnBusg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjjfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:04:10 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0282786c5so133695e0c.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426248; x=1798031048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i5MzWzzeIjHl6SPPnBpGFG6gtldLsiFnCq/GAlaeZxk=;
        b=dyGUjmb5Xec2Y6tOdbfwvlL8s9NwQ1rBdNYHmTs5xlben+P2naPm/I16sdzttdMmHR
         fGoTCeom0xgs7xOeB6Nf/5ZO0MMzNBzpKu9IMrZgM3ZvDfQsi1hwGFH2CZ48c+BzykJI
         Cd2PP9GxcsuBa1KeXvAR6vt/DLIqdPLN3a1dhZhGOcN6pRkt3Yc9MAdGBppe4xAKGU2S
         6nwZj7sV5ua3PnIhH+7mYdO6BLPYmWC2wuXCGmGjYaSCm+INLTmtyhjeaL4hj34+C6eU
         whWlqMDDqh7ekZ8FKwKJRqldluUBTlR9CGik3NBYdaA/hyNnZ4QIYgeKeynT4AK9kGNJ
         Phow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426248; x=1798031048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i5MzWzzeIjHl6SPPnBpGFG6gtldLsiFnCq/GAlaeZxk=;
        b=PCpD2h46wG+5bsYAXw68CB0Tur6rn/mqiGvTsUGXWHn6+eJtRnhmClkZg2awV5DZOq
         lmfWyLqAs24SueYwQFIlHSg6diMQSQhMqwLWtb053v22neyGU/hOdgFjl2TWBJq672D/
         YK7pv2qM0jo192gIz0N94qLDz7i+QqImuNUTbjmAnrdyD1coHVQmKMlkcqzSL2gtbz/y
         bzfS/7h/7HBJ7t7gbyTGQz9fNewbpx4lwnQwAWgAvtGJmhlgAUFaLXAaQhivhg/h29sV
         RIFbpdW4wxlohYcspw9GxtC0Mcvu58+zxHivVJxXfvh16T43Ov+2vhx0XVJiPDDB7brw
         2p7w==
X-Forwarded-Encrypted: i=1; AL+hErGEphGQVRZEqTz63SVfJXptljwdVuccXpqyTrc7G99u94m9FEnlDx1V49yUxr2Ul1idprGOtqnDCJIL@vger.kernel.org
X-Gm-Message-State: AB4q+uFF8XAA3Dlx0K0NfCkEqgCcn4vIzufRpTQO0pP+GmDLfl+Hbo4F
	LFQ1XJxWVdYemzHA/Tj0Yqd1Rk8lW8N+vPsqhzjm2Z1Ew6q9+enEldNqHCc0H9R5EKLgySnSOYV
	xTd51UO5NeGBnIKnyGYbzu9czXWAKOgVxlHrDeHsBXtq3DSlSof8XlwPW77d2mooeGwMscARD
X-Gm-Gg: AZFdTZfz1aNY4LuLXZV1PXNg96zNTPGOQDoL7hdWeNyR+qvVPlsJhJWheb6DjKb9d2f
	uh3EgiUuJK5YWHzHHILNvEe4kVb4oNafqYjiWh462hC1rAb1z1HdcTuwbEVdSP9g9PDrHYI3TlT
	z5vQQz/nqTm8cQqVPwNzVjf0GuH6TUP8MmIrHsYrZnnIu2M0OWpIFnfiY2H3BxNSDVi61e9M7GS
	LWHrroWtCv+cAWpN8itA1uGIe1aHL2gR2KCpgdtoZ8SSl0DU8FrpZl8dF/aqulzEO1In0XrAN2D
	1Biqk/rrpFWMocxCDOfmAYV86GOxkcQJVy4T/lqfHmPxp6g2kQbngSS3jqVMPqlUD0z9KOQyHZs
	/Vdm1BuUk2MUXMshKPuY4OkimUxwgU94ZoXQcwFEAF92hNd1erAlyDET9XpsW4AWj32OM3+Jdfs
	hta3OYdg==
X-Received: by 2002:a05:6122:e003:10b0:5f1:b43c:5aab with SMTP id 71dfb90a1353d-5f1b43c6061mr224619e0c.3.1797426248421;
        Wed, 16 Dec 2026 05:04:08 -0800 (PST)
X-Received: by 2002:a05:6122:e003:10b0:5f1:b43c:5aab with SMTP id 71dfb90a1353d-5f1b43c6061mr224542e0c.3.1797426247855;
        Wed, 16 Dec 2026 05:04:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm77983366b.73.2026.12.16.05.04.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:04:06 -0800 (PST)
Message-ID: <bbd36df7-ea7b-4c1d-a6bf-1c5ee2c5f205@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:04:03 +0100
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
Subject: Re: [PATCH 4/6] drm/msm/adreno: Program the SMMU aperture when the
 secure world can't
To: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sumit Garg
 <sumit.garg@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261118-adreno-scm-fallback-v1-0-e99cdbf3121d@oss.qualcomm.com>
 <20261118-adreno-scm-fallback-v1-4-e99cdbf3121d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-adreno-scm-fallback-v1-4-e99cdbf3121d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tT1qz-bBwcx4JTqk7zo2hUKlrGAw_Lf-
X-Proofpoint-ORIG-GUID: tT1qz-bBwcx4JTqk7zo2hUKlrGAw_Lf-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX7LB/3DNDRGjO
 kEy/xC4FDz4MbszSYjHtg0OXdVpoeb5GLJWZTHk47ItFfhgSV46xVBkTOuYOG5cF/3nDkoRgeA2
 QHZsCAmSZNEEHwRQZJUppPsX0Qno9I4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX6ZDpW0MdoS8S
 POOzgQCwvFpbQMeW+sZowv07EsNAMyqE0wNfJkisQm6LkubihWVsFLF8LteY//Uqn1HNoHoOc7z
 XOlocIw/HbFnUvHAZX7mNzlRyIQdMRHMiz3KJw1hcRNcm1sRJxlnqRzkDQcF4AoqAyG2I659x/T
 KGZX1V0xEUNihb0z55bGiJ68nRvANVmB7yKRo69b24C7qsDwBZt9scQrMTeKyVZisL5M0qkiRri
 D8lg6fdl/FLhBi+AZnOxpK6q5bQMLNh/rNkfNEqGka+E5YZzY+xRLUy1gHsPOf6XocFidRVJtSk
 N6Z4ZFfISj721Mg6L7F2KwJmIiJLCpkyXN1u5kNj8JQO72ku8wyGeWs5JeklBOwBWrPDFw97QdY
 Efhc8+UlOce3GKq1mBGp49hsnwK13aZMswbeWC2w029c01YiS5bs00v39L+Km9zFPz1lr7tBs5b
 mDa0V0dUntISvQc6i+g==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b228c4a cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=tbUVMzGWZ8bGTt1F5tgA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051

On 11/18/26 2:08 PM, Puranam V G Tejaswi wrote:
> The CP switches pagetables by writing the GPU SMMU context bank
> registers itself. It reaches them through the CX SMMU aperture, a
> register block in the GPU, which has to point at context bank 0. The
> secure world normally owns this block and programs it when
> adreno_hw_init() calls qcom_scm_set_gpu_smmu_aperture().
> 
> Some platforms have a secure world that does not implement this. Nothing
> programs the aperture on these platforms, so the CP cannot switch
> pagetables.
> 
> If the SCM call is not supported, program the aperture from
> adreno_hw_init() instead. Point the GC aperture at context bank 0 and,
> on GPUs with LPAC, the LPAC aperture at context bank 1, the same way
> the secure world does. Disable the other apertures. The SCM call is
> still used whenever it is supported.
> 
> The values depend on where context bank 0 sits in the GPU register
> space, which differs between GPUs, so they come from a register list in
> the GPU catalog. The aperture region comes from DT. If DT describes the
> region but it cannot be mapped, fail probe. Add the lists for A702,
> whose entry Shikra's GPU also uses, and for A753.
> 
> Signed-off-by: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>
> ---

Rob, Sumit - how does this fit in with the secure mode work?

Konrad

>  drivers/gpu/drm/msm/adreno/a6xx_catalog.c |  9 ++++++++
>  drivers/gpu/drm/msm/adreno/a7xx_catalog.c | 10 +++++++++
>  drivers/gpu/drm/msm/adreno/adreno_gpu.c   | 37 +++++++++++++++++++++++++++++++
>  drivers/gpu/drm/msm/adreno/adreno_gpu.h   | 21 ++++++++++++++++++
>  4 files changed, 77 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> index 4ef2bd6e7ad2..fe1902b8de16 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -736,6 +736,14 @@ static const struct adreno_reglist a702_hwcg[] = {
>  	{}
>  };
>  
> +/* GPU aperture: GC to CB0, other apertures disabled */
> +static const struct adreno_reglist a702_aperture_reglist_regs[] = {
> +	{ 0x00, 0x000a8000 }, /* GC: CB0 */
> +	{ 0x08, 0x00000000 }, /* CTRL: GC only */
> +};
> +
> +DECLARE_ADRENO_REGPAIR_LIST(a702_aperture_reglist);
> +
>  static const struct adreno_info a6xx_gpus[] = {
>  	{
>  		.chip_ids = ADRENO_CHIP_IDS(0x06010000),
> @@ -1198,6 +1206,7 @@ static const struct adreno_info a6xx_gpus[] = {
>  		.quirks = ADRENO_QUIRK_HAS_HW_APRIV,
>  		.funcs = &a6xx_gmuwrapper_funcs,
>  		.zapfw = "a702_zap.mbn",
> +		.aperture_reglist = &a702_aperture_reglist,
>  		.a6xx = &(const struct a6xx_info) {
>  			.hwcg = a702_hwcg,
>  			.protect = &a650_protect,
> diff --git a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> index 9465ffa3dd12..43d681aa3c2e 100644
> --- a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> @@ -279,6 +279,15 @@ static const struct adreno_reglist_pipe a7xx_dyn_pwrup_reglist_regs[] = {
>  
>  DECLARE_ADRENO_REGLIST_PIPE_LIST(a7xx_dyn_pwrup_reglist);
>  
> +/* GPU aperture: GC to CB0, LPAC to CB1, other apertures disabled */
> +static const struct adreno_reglist a753_aperture_reglist_regs[] = {
> +	{ 0x00, 0x000c0000 }, /* GC: CB0 */
> +	{ 0x04, 0x000c1000 }, /* LPAC: CB1 */
> +	{ 0x08, 0x00000002 }, /* CTRL: GC and LPAC */
> +};
> +
> +DECLARE_ADRENO_REGPAIR_LIST(a753_aperture_reglist);
> +
>  static const struct adreno_info a7xx_gpus[] = {
>  	{
>  		.chip_ids = ADRENO_CHIP_IDS(0x07030001),
> @@ -465,6 +474,7 @@ static const struct adreno_info a7xx_gpus[] = {
>  			  ADRENO_QUIRK_PREEMPTION |
>  			  ADRENO_QUIRK_IFPC,
>  		.funcs = &a7xx_gpu_funcs,
> +		.aperture_reglist = &a753_aperture_reglist,
>  		.a6xx = &(const struct a6xx_info) {
>  			.protect = &a730_protect,
>  			.pwrup_reglist = &a7xx_pwrup_reglist,
> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> index 54f337475231..c3c84629c5f4 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -675,6 +675,13 @@ int adreno_hw_init(struct msm_gpu *gpu)
>  		ret = qcom_scm_set_gpu_smmu_aperture(0);
>  		if (ret)
>  			DRM_DEV_ERROR(gpu->dev->dev, "unable to set SMMU aperture: %d\n", ret);
> +	} else if (adreno_gpu->aperture) {
> +		const struct adreno_regpair_list *list =
> +			adreno_gpu->info->aperture_reglist;
> +
> +		for (int i = 0; i < list->count; i++)
> +			writel(list->regs[i].value,
> +			       adreno_gpu->aperture + list->regs[i].offset);
>  	}
>  
>  	for (int i = 0; i < gpu->nr_rings; i++) {
> @@ -1193,6 +1200,32 @@ int adreno_read_speedbin(struct device *dev, u32 *speedbin)
>  	return nvmem_cell_read_variable_le_u32(dev, "speed_bin", speedbin);
>  }
>  
> +/*
> + * Map the GPU aperture, so that adreno_hw_init() can program it when
> + * the secure world does not.
> + */
> +static int adreno_gpu_aperture_init(struct platform_device *pdev,
> +				    struct adreno_gpu *adreno_gpu)
> +{
> +	struct resource *res;
> +	void __iomem *base;
> +
> +	if (!adreno_gpu->info->aperture_reglist)
> +		return 0;
> +
> +	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "aperture");
> +	if (!res)
> +		return 0;
> +
> +	base = devm_ioremap_resource(&pdev->dev, res);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	adreno_gpu->aperture = base;
> +
> +	return 0;
> +}
> +
>  int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
>  		struct adreno_gpu *adreno_gpu,
>  		const struct adreno_gpu_funcs *funcs, int nr_rings)
> @@ -1238,6 +1271,10 @@ int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
>  
>  	adreno_gpu_config.ioname = "kgsl_3d0_reg_memory";
>  
> +	ret = adreno_gpu_aperture_init(pdev, adreno_gpu);
> +	if (ret)
> +		return ret;
> +
>  	adreno_gpu_config.nr_rings = nr_rings;
>  
>  	ret = adreno_get_pwrlevels(dev, gpu);
> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> index 2911d440ab17..021802c6830c 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> @@ -88,6 +88,19 @@ struct adreno_reglist {
>  	u32 value;
>  };
>  
> +struct adreno_regpair_list {
> +	/** @regs: List of register offset and value pairs **/
> +	const struct adreno_reglist *regs;
> +	/** @count: Number of registers in the list **/
> +	u32 count;
> +};
> +
> +#define DECLARE_ADRENO_REGPAIR_LIST(name)	\
> +static const struct adreno_regpair_list name = {		\
> +	.regs = name ## _regs,				\
> +	.count = ARRAY_SIZE(name ## _regs),		\
> +}
> +
>  /* Reglist with pipe information */
>  struct adreno_reglist_pipe {
>  	u32 offset;
> @@ -129,6 +142,11 @@ struct adreno_info {
>  	 */
>  	struct adreno_speedbin *speedbins;
>  	u64 preempt_record_size;
> +	/**
> +	 * @aperture_reglist: Optional GPU aperture register values. Used if
> +	 * the secure world does not program the aperture.
> +	 */
> +	const struct adreno_regpair_list *aperture_reglist;
>  };
>  
>  #define ADRENO_CHIP_IDS(tbl...) (uint32_t[]) { tbl, 0 }
> @@ -250,6 +268,9 @@ struct adreno_gpu {
>  
>  	bool has_ray_tracing;
>  
> +	/* GPU aperture, if the driver may need to program it */
> +	void __iomem *aperture;
> +
>  	u64 uche_trap_base;
>  };
>  #define to_adreno_gpu(x) container_of(x, struct adreno_gpu, base)
> 
