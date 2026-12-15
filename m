Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301918;
	b=BpYet4xgkoqCNfQ0dPQhGPdWaGxQ7mOyf0Q8SfxXKSTB/y0+/ViLJ6OIG3SOgpbwYJ7K
	 Vo/oRk2pNIv0yg3chCnTywO73CqJSDcAC0dwKNVONSiiNYM4ijzF/QJtfl7QiwQUdp+mT
	 cKADpnIQ7o/+10fJydITlTs8pPiSVx2je35KsNZ458jHkJOgaS7FePZZpdpVIf2lvgmn7
	 nRyAsDiTTP2plY/wlVt38SXGgXjLRJoE2U4Jv21hwW9J1K1JDylQC1F9i9MgNuAqSY4wY
	 1okPWyieuLj4Av5VJd4YuFCjgvj4JdTf+lsFXyhCZDf/f0a0aLj7fE8U/13Z2QnsgMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=;
	b=KWRO6Pvnf7jV4HzV7FSbw8we5PmqXFPfPhoXbjL1De4UNyM0kfzJyCxLFpv3GKsK31PT
	 Ihi+CKBniMffnjOdxmtI8TqyxPLvP7ZKqzFg6HOhT15TsC4B+2aYIQK+chRQVOf7ge8ys
	 ptVaXa3DockkRbGJLj9LXArUUNWo8E+7IrsAnyo9PV+PKOgdJGsBFaMAeTjhhoLqwkVqu
	 riSHiCrwVzL72iMQYps5Wtdxy6A65QrpTgw+nFxb5h9/Exb6HkX3hBcLIyNLn990No7Hg
	 rDQ/NzUe0oT7l5TsGVQFA/jpcsZYlJiIZB6BWtaI5zqzd3tbLl2IhVAlJq/AKw509qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPv2Bnto;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuM0SNeB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2E3606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPv2Bnto;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuM0SNeB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6Qqj2214981
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=; b=RPv2Bnto/Hf4qVLa
	pKKstI+0L6QZZ+l+eCnR0zJVofU/szCAQH3H7lXF434Z9+ZdUk9aj6UJmCtTK6mg
	gaLnXoRUNOAiEKG8atzs8OlbWc5QaXi77HL/kDEEx1j9kHY45QcwRlq6WveJIOI3
	XOFO6+FV2QGQ3xd2LQ+oJQ3I2Qyz2tiNsz2qmLsBZdN5tMZXTrpL2aC8S1pjsnAo
	48qWsDUf1gU9ke+eNf++4tPFl5jpleBw9gsRYfGNcWPmUUf8tJGo/v26dvTgcA0H
	fm0G1cyjzRE0/OI+avpyrWOIxueTuRtQYoQ1wbbaYsdY10zE+/MZu89HytT1RAex
	60hzvQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s8xxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:31:56 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b587df8d13so56535c88.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 18:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797301915; x=1797906715; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=;
        b=WuM0SNeBWoVOf1G0o7yXgnn9m/+Hd6BHjLwqubazKl/1Y2cEqWkwG41yzikZTuwNdn
         iyfZXnlZAlT84GG0ICbepYVU5sDpVFPc/yfSotMw4nt66joBsLLUCmSLwTpE2qd3P9XN
         wF5P+pdMfYNKOFaLvF8Dmd3Ekj8zmWRcapg9Z8xe/y7Ms52v95u0NauzM1cBMjqn3nOf
         z9/N2ptUyrfMaf7WT8NkNWNpeUxP5NOycSOLNaSh+DZq8OuB5UlAAnsgMH+pgvGIii2V
         7N3KyNvwXA2CyqCae/iu2bMrvXi8S914vDm2gmj/NvEwokp/0NfcAm8m3x8cmHdLI66q
         h2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301915; x=1797906715;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=;
        b=EcBLB9SkU/ms4nuRDWZZrZnqMrD055fs2JqWyvhFa+EkSeTD9C1fiebnq/0s3rimOy
         ynIhdT1ut0UPoZNtpZVWBlL2MM0gkW4zlj+MzpgSdrmdm/2KR8FYV1zVAruzE5PP1Y22
         rGAGxRKvcx4TAwreKU9+G+mpY4qPSIcbsn1AIhp2n73XN04KJAQ1Bzk9sqs09ZW/QVci
         lznajNGkFuf07dp7fsyTVfZ0YRYDh34p+r7J9LqgIMdq5obJZZnG6cpsICiJnot9OZ0w
         2bAUdOWx6MBIBVgVYeWrP2qPCQUEtGWBKc/PBsLTrOiv4jMdUIie7Jcnv0B66U8DiAQn
         1N/A==
X-Forwarded-Encrypted: i=1; AL+hErE4gg892PNi5BvEu2maICVb1VXLa2K2/4Wd3T/5tahbXdd3iR6MSP0a5erdjl6fLHH5C7W5u2lvcJrs@vger.kernel.org
X-Gm-Message-State: APuU4Z91xJn19C9xOFxkFZpQy87uj884FILAFi0+ADn74E2YctGhCoNx
	WtvVFZVWiSRrg1UYd8bf0+gjoZ1P3d7Hgtru7o0mgV83Kuuilxr//yWAH4neyXZgQxVrUTTjZkh
	Rw4IyHCKf0QiaL966ZQdrlQ0NegXsA1a+ecs4HAH5Qt50knxvRADwp4DWofVGikyg
X-Gm-Gg: AZFdTZfnr20nHhmspXW1uuKFF0goAfeO4MrYXVEYgcMlErEEDYPvzcKEOBUy+CHURUz
	jztfi5AYVpKs5LwdQzKQci+aVxWWqknqlCZaB8foAFOcPc2XrlRyohRM+Ep50PJrB4kJxgNC5lw
	yZSS3Y9vUXSvdIpIVoeJD0PsZV6Wgx5a1vR4p9JKXH+DbK1lGiN3rEVEIIg1JyO2N/DwTHHWJZg
	0IXUFxkVS+CldncLYvSGKZ0LM4Wr+SaXPQuYa7+jZmI1erk50yuLSmz4qtSLhv62zMW+fBvv3y/
	iT1UlEJfAjY49Lj+fWRenctMW3Tjqa7JvR2l+HbzUVbq/xFGSO7aTne4aYWT/MC5/Q/yFzs48ZR
	YHZXC9P+knpt65woQLERj4vuBbvd+lF+Jgh1K7FQJaIG2B4ATGWfPR1mxJcV/0BjPq7XJNxTNSF
	ICxvE2EO3fEhKZ+6kfJ7q6+ga5EUruNE8TsTKRrJnh
X-Received: by 2002:a05:7022:b048:10b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b785eda756mr103549c88.4.1797301915071;
        Mon, 14 Dec 2026 18:31:55 -0800 (PST)
X-Received: by 2002:a05:7022:b048:10b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b785eda756mr103519c88.4.1797301914454;
        Mon, 14 Dec 2026 18:31:54 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm1018078c88.4.2026.12.14.18.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:31:54 -0800 (PST)
Date: Tue, 15 Dec 2026 10:31:45 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Doug Anderson <dianders@chromium.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        robh@kernel.org, conor+dt@kernel.org,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        linux-arm-msm <linux-arm-msm@vger.kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org>
 <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwOSBTYWx0ZWRfXweaPX95euQMw
 KAZDuffq8Mc8FBg7cO8mc2VQcWXyrG6fJZTUGv0SDb1gjUgGRuFYkAXxKNo9Y1cbXnpYoPxZMcV
 /AQH6ao23V32t+qScHBIGJ3AkWmCtO0=
X-Proofpoint-GUID: 8w3KVP-tNlfsm0VOcaNn35wYASPDZDzV
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20a69c cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=usIGo5EwvzM0Fc1mLfMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 8w3KVP-tNlfsm0VOcaNn35wYASPDZDzV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwOSBTYWx0ZWRfX/0nB35FDvgfG
 MECUjxN4bg5sFeAt/vOleH9MdCRehLwzgcvPWAYEIZ/n3yJ+XrbFsOcPvYf+EJKdNyU8atG02Ko
 uJLN1CUA4rOBXf8ueTLaPMvSST3bjRZ509Kb89TpPcvGIOAmSjBh+wyL9QKuOqWJlzweZ8VRyMd
 eHqMgl0JwNHMfBL71XACblf5+2no0cptOYWI/YPvzXxPmBC+SkCVuFBcxD5Uu/H+vGZjJPL5rvG
 2gO/qtALOXvkjVKh2UbAJrBqyBbnA9NTAKA6ELqw5cwEKP3VZokv74gAgqBTc8FTkpqywkK69di
 aIPgqKROI/hHhhkNSuJqSguG7C2Hfxz6GdBpVmEH/4VG0+bDpBRGOV5v4lOPSpygptv3y+NJxej
 AWrZ5VjfbBW5eA0O5bo9zSh02r0m1B8kwCbkUn4ptV3runkq+gS3O074pYiGs9+hLRhZMa2cX7r
 1VH2shvgIS6UbI/belA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150009

On Mon, Dec 14, 2026 at 09:23:16AM -0800, Doug Anderson wrote:
> Hi,
> 
> On Sun, Dec 13, 2026 at 11:25 PM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
> >   hardcoded short delays
> > --
> >
> > commit bf94fb289dd351d9e94c40399230f806b7c71166
> > Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> >
> > drm/panel-edp: Add Chrontel CH7513
> >
> > This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
> > (panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
> > delay_200_500_e50 timing profile.
> >
> > > diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
> > > index 66bef06f2c5e3..26c288af9ee9b 100644
> > > --- a/drivers/gpu/drm/panel/panel-edp.c
> > > +++ b/drivers/gpu/drm/panel/panel-edp.c
> > > @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] = {
> > >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
> > >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
> > >
> > > +     EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH7513"),
> >
> > [Severity: Medium]
> > Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
> > with hardcoded short delays?
> >
> > find_edp_panel() falls back to matching panel_id alone, so every CH7513
> > reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
> > unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
> > desc->delay struct, wiping out DT HPD delay properties as well.
> >
> > Because CH7513 can drive arbitrary downstream LVDS panels that routinely
> > require longer sequencing delays (for example 200 ms enable, 110 ms
> > disable, and 1000 ms unprepare), forcing these short timings can cause
> > visual glitches, power-off display flash, or failed power-cycle recovery.
> >
> > The commit message also calls delay_200_500_e50 "the generic delays",
> > but it is one of the shortest panel-specific presets rather than the
> > driver's generic fallback in panel_edp_set_conservative_timings().
> >
> > Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
> > driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
> > and panel each enforce their own power-sequencing constraints.
> >
> > --
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=1
> 
> While I haven't dug into all the details of your bridge chip,
> Sashiko's review here seems sensible. If you believe Sashiko is
> incorrect, please let us know.

Sashiko is right, and I'll drop this patch in v2.

I went back and checked the board schematics:

On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
not by the CH7513, so the panel-edp delays directly sequence the
LVDS panel.

The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
from Chrontel's default Boot ROM image ("CH7513A000"), so it says
nothing about which panel is behind the bridge.

So v2 will just be the DT patch, using the default conservative
timings.

Thanks,
Yuanjie


> -Doug
