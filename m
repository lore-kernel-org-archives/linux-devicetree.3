Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837668;
	b=C4i1rXcraxbPE1fWOiOhiawopoHfmPr1MX46SC9Y5flNVgywlJcG9vNEuMTFz4POzPYz
	 H4yXEn0NEOtLWgojnQUMlINIfj8eZ7Z2RfXOe8bzWowXP0hszJ8/b0/eZDZmOLhJvQVp2
	 QH6Tv0xEzE69ZXymLTOrjdGijf9bcJSVLI+Mp2B6yPZbGLLQwktxxASgoMyzLJZVLumER
	 I27Ss8NqVqNCQvBKKjgz3h1okcdjvDFImtUcqicNjXApmHHMXs+1h5S5TG3APlkpt535c
	 qM49xXZiRQUQCyPF0WjoF9Y8qM/FlQ41JCQDByEmRHFTXKO3a2YLyjGbJLmwcwoDk3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=;
	b=E+vutO1GkEWmnGZqDWqJwqeTTIm3TmbQ6bYOmVMgoJdgLYG9KXx/xpM/JJq7PR9mRbNV
	 IHfUtSfCpkRxB8/4B/AiNYyV5jw0qU3ztMJ2tv+dNsxdsEpepQQ3dv4H0sRMT1xaXXDl4
	 6EZV0Boh8Bv40fbM//0wN/KU76+DzTXiKI3dbG/72qIA/xGrJfhOVdgrDukaR+BV2tBpR
	 8GKCeAhHnmPwQip+mJiN97d3F+oph8E/uRiwcoYat2Dr/ub2gHql3jIv+XCKKumEcRCnK
	 TCeQiiP3ol9DUDm/5o0QtyQPiJQmSINldXbG7u4R0oq2mOQ6DleHTN7/ed2USWiSGkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+hsKSGm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNvZbXLZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF15D606A339
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF15D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+hsKSGm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNvZbXLZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6hQe12269137
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:21:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=; b=D+hsKSGmuPU/ThJJ
	CL4xGtCFekgbEeRuti4xWAAwN1uRYI6HqLesnvSq7PAnKhfsSnecT/oiUj/6W0Bw
	qAwQeYNq2k5WrlYxvx1XQKDHMp6gfzfR5d5F71cV2Zh6zKrE88LOlZDwGwwGze7B
	ijlQpre/XfgtRlydARt8AnZGQ/e9HbPTwoKucurDU4kEZcZk2vSeZSIEiWCIFnlV
	q3/e7PHpg5e0BiJWwP8IrHDtN/cy7EXCAzuSlewgBUrFRdqNxhb7OmvkZF/bh2Ye
	CJarNVkxE7ZxDb9v/Xq6TPt8FdUuDYotiKKtdh2tu2fNxDHhOoF3iyIBVGVg4O66
	fGOGWA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jr3yj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:21:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7316bfdd6so4714465ad.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797837666; x=1798442466; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=;
        b=dNvZbXLZSAZ9KWx14tSXvlf70bA4Fg4lKDNA13NDDHlmdEcvNDq/n71bxiOYuRhHpt
         g9VC9Im4ye9no4WDr25l5h8F6pLFF3k0kT3bfsrk/hD/bwCBZw8JhPpj54JM+kbQgkyp
         UN5bfynwWtXUXH95xQXOdMqVfaVM+mIzPoWgZCsTDjl9jiFkTPNjP44TP7xSg87SjKVo
         9PDs30k08w4+afvVWvEDg5JlXOqEuB1voVRMghaunLBH2gh6VDCqXqY0uM1LbRXF8duV
         pikeDbre7ETn/dV7wX1rVrl/jcQRk667FQkVfbHyQZK0eN/k6KwmGMPVD2KQSQFgdqnq
         LPcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837666; x=1798442466;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=;
        b=WsCAMR62WNLaotfJGYR8p390SqsTBKrh/48zkkKuBtAxUUMljip99SJ6RoIm8Uboux
         h0SlyA9pV71PW0i/lKtTbxWMELrHC4OfGlMwgl3Acpk0zGncSkYfJWMcCNSivOsbV+75
         e9pSGIVucCskb9yDJudlXSS7oz1iPqrJ8Cp3Z2HDdcI06TnmV98R2nG3FmFa1JrFJVaZ
         hSUU6VDUTaonxkSqBsHgU3dZd7Js4pZQcqggPzBIQlpEZE43I9O/2TEXNbWg6ftnIIuw
         bTOf41xCa7F98zK20M2j51GcePxPGE/B9dcIIjDq7a0bcnkMLtq+DmeUepWn5QzWgB9H
         5n9A==
X-Forwarded-Encrypted: i=1; AL+hErET0+Z19dLiKCncY090SL/UsLFO5LwjIDJXE+L7CbYoGLl5oSB5NUy/a5JcL66T7u3mmM8vyp9ZrkRe@vger.kernel.org
X-Gm-Message-State: AB4q+uFObJsw8Wi3M5bAKlaeZOg62bGQ357sFleFEwmonew4r3mSREBT
	iOrUJO+majlNfoZX/vRmpqnvtAiFaGC/olL3gTk6H9IDwMJ2bM4GSpduUqfSS2RVj4x8xaEEn7X
	hvqcwnor5ChS42gl8T5geNLlCkLKq1WSKdAfekwp9Fw5zmE1qyD0FG33DsbH8pUak
X-Gm-Gg: AZFdTZf46hGAMUB6a8vvfQIrvUETw2yooBOBdAc3RnlSofN7eU5fYM81OLhJg16yqdZ
	RiDv6VdnYIb4dJQvvNRHPmZt7oV9a/OjqBNKxfFTNP8LiiZt4m3W/d8xpyIxAD7JLJANLHMhU0G
	I+U5OgT/prQhij3q3MyFCk3ZZL0YsaCdB0fOTURaXejR2oxJC6AzwfvXZD0FvpwLVftgJs+ADKu
	cnRY0FH85T0aGNeWHS4FNOHL/pY/FZgzs9XVgrqxfiYI0uSBN4/UE60s3vHap3tEX3KiCY939u3
	kgvb1w13UVcwFA7k4pM19XLWRqkmDcVm/IqYxjeZrFSSEuUGh3xrH0CeXOiriVu2kv9I2Ysuvdr
	CuZBSLcVsy4BmS2GeR2aEWTbKz6Cl/PDirqgMrW6u9m1T968EIe5Nci1EfkuDusgZCCsgt3//rc
	BYhqefKb31ZQ==
X-Received: by 2002:a17:903:2311:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f58ccc004bmr46113165ad.40.1797837666109;
        Sun, 20 Dec 2026 23:21:06 -0800 (PST)
X-Received: by 2002:a17:903:2311:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f58ccc004bmr46112945ad.40.1797837665593;
        Sun, 20 Dec 2026 23:21:05 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm5504075ad.8.2026.12.20.23.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:21:05 -0800 (PST)
Date: Mon, 21 Dec 2026 12:50:56 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Sunyun Yang <syyang@lontium.com>
Subject: Re: [PATCH v18 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI
 to HDMI driver
Message-ID: <ayjTWLRAvvr/Xyc7@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
 <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
 <DNO20P0VA1LP.14C4PVJCLAZU7@bootlin.com>
 <20261218181820.GB1102805@killaraus.ideasonboard.com>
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
In-Reply-To: <20261218181820.GB1102805@killaraus.ideasonboard.com>
X-Proofpoint-GUID: WVYAmbuSCvyS4PsoIuQ5p8MLQgvRwJdf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX2uvRWyyxxnJx
 WSZP+U1QA5vGltom48jNJ6buajIkmRuFDwV+7bZJIQKdPuyU17jetNrolCAejxaz+JpfcRmx9Ad
 kedVjrIgoByNNg6heRe9JKawrq4Hz74=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28d362 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Kz8-B0t5AAAA:8 a=EUspDBNiAAAA:8 a=oR8i_hDiTYMFqalzM8gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-ORIG-GUID: WVYAmbuSCvyS4PsoIuQ5p8MLQgvRwJdf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX1+j5vui5oO6f
 16qaFsSHVCuD3AFLzTdpIaln13W3UEKd1IFON72RcTsWCWaw4fLknxIjQjCLk35LTwYd+NvKxz+
 ueydN9Fx9/X0tyMcqVz4x6LX5uQvgB3dn0PfJR9L8iLJiABGD9QpDbIpGhBiWoZzpIJMD9mW1Xq
 afWg2/TM9OSHKt82U7pApZw3smBpkwC030XCMKjPpEqUnycDC/rq7H8hJply2LR1/A62Zowuy0x
 BSLR9lAYxpejboam0hB2VaJ1MgCtlQjGmbKHCHufD9QNa19uR8QomMVG8Cb4rnOwNjCzMTqTugC
 ymbkuV+HFWjoqU0m/50ZA7w9JFAwdUE+G71AQpoi9E95dEszq4dAXDtJVytZx2tzW/zUvi+7ADZ
 5/mqpbZwvkQDBoFVmBjEFx2esFAT7FNXb8fniFCA7+ptgL+Pn4kO2fwSYMeOcFjCwsBaKiXnOCY
 +G4OyqkJGPUaj/YA8Pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210020

On Fri, Dec 18, 2026 at 08:18:20PM +0200, Laurent Pinchart wrote:
> On Fri, Dec 18, 2026 at 07:02:09PM +0100, Luca Ceresoli wrote:
> > On Fri Dec 18, 2026 at 8:03 AM CET, Mohit Dsor wrote:
> > > On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
> > >> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> > >> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > >> > > Hello,
> > >> > >
> > >> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > >> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > >> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > >> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > >> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > >> > > >
> > >> > > > The driver supports:
> > >> > > > - EDID read and mode filtering via custom MCU command protocol
> > >> > > > - HPD detection and interrupt handling
> > >> > > > - HDMI audio output via I2S
> > >> > > > - Firmware upgrade via sysfs
> > >> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > >> > > >
> > >> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > >> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > >
> > >> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > >> > > > new file mode 100644
> > >> > > > index 000000000000..8700933ba0f0
> > >> > > > --- /dev/null
> > >> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > >> > > > @@ -0,0 +1,10 @@
> > >> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > >> > > > +Date:		July 2026
> > >> > > > +KernelVersion:	7.3
> > >> > >
> > >> > > This should be 7.5 now.
> > >> > Will be fixed in v19
> > >> > >
> > >> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > > +Description:
> > >> > > > +		Read: Returns the current firmware version loaded on the
> > >> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > >> > > > +
> > >> > > > +		Write: Triggers a firmware upgrade of the chip using the
> > >> > > > +		firmware file loaded via the firmware loader.
> > >> > >
> > >> > > Other then debugging, what is the use case for triggering a firmware
> > >> > > upgrade? It seems to creates lots of complications in the code and exposes
> > >> > > and race conditions (see sashiko-reported issues). Maybe starting with a
> > >> > > simpler driver which loads only at probe time would help reviewing.
> > >> > >
> > >> > > In case that was discussed previously: sorry, I didn't find the discussion
> > >> > > after a quick look at the (many!) previous iterations, can you point me to
> > >> > > the exact thread?
> > >> > The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> > >> > firmware post-deployment (e.g. via a distro package shipping a new .bin file).
> > >>
> > >> Sorry about the delay, but I'm still not sure about the use case.
> > >>
> > >> Can't the probe function just get the firmware from /lib/firmware as usual
> > >> and send it to the device, at probe time, before the device starts being
> > >> used?
> > >>
> > >> The distros do take care of upgrading the linux-firmware packages.
> > >>
> > >> What am I missing here?
> > > The LT9611C MCU has internal flash memory — the firmware is written permanently into the chip's onboard flash, not loaded to
> > > RAM at each boot. So request_firmware() here is not the typical "load firmware before device is used" pattern — it's a
> > > flash-write operation.
> > >
> > > At probe, the driver checks the version stored in the chip's flash:
> > > - If version == 0 (factory-blank flash), it provisions the chip from the file in /lib/firmware.
> > > - If version != 0, the chip is already running firmware and there's no need to reflash — doing so unconditionally would add
> > >   significant probe latency and risk disrupting an already-functional chip.
> > >
> > > The sysfs firmware attribute exists for the upgrade-after-provision case: when a distro ships a newer linux-firmware package
> > > with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash via the sysfs attribute. The driver intentionally
> > > does not auto-upgrade at probe because comparing file version vs chip version would add I2C reads and complicate error
> > > handling, with the upgrade being a disruptive flash-erase/write cycle.
> 
> Isn't this reinventing the wheel ? There's a firmware upload API,
> firmware_upload_register(), that creates sysfs attributes and exposes a
> standardized API to upload firmware in permanent storage. Is there a
> reason you can't use it ?
The firmware_upload_register() API is designed for cases where userspace provides raw firmware bytes through sysfs. This
  driver takes a different approach: firmware lives in the standard linux-firmware package and is loaded via
  request_firmware(), the same mechanism used for every other kernel-managed firmware. The sysfs attribute here is a simple
  trigger to re-run the same load-and-flash logic as probe time, without requiring any userspace tooling beyond having the
  linux-firmware package installed.
> 
> > I see, thanks for the clarification. I'm not sure I have read it in the
> > commit message, ,so maybe it's worth a mention.
> > 
> > I took note of your v20 to review it.
> 
> -- 
> Regards,
> 
> Laurent Pinchart
