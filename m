Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577450;
	b=fAAjBbv6g2JEMneksgk/OFFf56fmwe+U5ePXfS+DWRcBzPeIfrNlgCqjnVlUrfgabb4k
	 JIerw+B9T0kDOv23bBA5gx9GrpF9BDhoFoppKRLP347ygms5cDg0er0XhC4IGR2w4NXSG
	 Db3gD4T1ZgPpSnZRantTZA/QXKZ4+pMHhM8EjLew7L8AAk5rn/THfLOpR55KM44/liFnW
	 O5Nevas1qiAKJQ0ldk/U7ilu5DBlhMgFzNB3gQ1Ht4t1yffMzxwMULS8YPt/gG7KqS+U0
	 ZoGFXvc9XHI0qziJZKdlMuzG0UG+16NKp1U/0F0bepO4RyIKyYWXJIr4cHAOJt/NdAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=;
	b=WbStOVFRT0DH8AN+9sMMATDJNharKBV4NKmW+y7Dq6ByJkeQPd5u7n11JFCRhh3pC6+h
	 NYKq6vN7ErdVjmjzEOX9hIMj+ZSO9li7sc+ytr+VMY5jXnMvTx527G2AQ6067WpDjzgwt
	 8XuD2hfFHpUcxfv6ZM/qKa7Qq+5PrB8GKIng1M/05dsV/x2WPWNMmHhtRh5ts9JDK1M6T
	 3QM4z9NlV7TOlqxbgOtzOseXlpmwCSXdSaVmmsVoZYLR3kDwK+wvh+PdyRBaEyM2Q9ZVZ
	 kV/wuT4NKy+7Q28On/Lie2z1HdNMlvSc861gclVso0cvC8tnN5j/7XeE+4LQzqdo76g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GQsJIxy/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eUwz8q/b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB25B606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB25B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQsJIxy/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eUwz8q/b
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6KD3i1692319
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=; b=GQsJIxy/xp7L6dO5
	qd14MG6FDsVhi/B67N1bOnb46FIoniOWUk2JFcVx2uEtpqKY7KN/e/5YUhsEnKb3
	jPBnJe8mlHo6h1bQufqZNBbKG7xPidB/QiZIOBuXWQfdrKclHYGt3CJa1Lga7xNj
	groKKVkEIJReXwEI1Ki3y8wqSA9zEUCW0wiqZBsorF5vDIQgxpD+YRutH1O510OC
	WmrouuP9GLMSZKIRdGZaa2jAAivXnOd34g7/KlMe8vIGayYftZMDQYkeTLN6fie/
	Tjq7tyg5bVORDn+3F5E7ucOCSgnmuSVVRCYBku2RVwrOC71oPYXzDlOgH3CwuWun
	40oL3Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp052y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:04:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1594024eec.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577447; x=1798182247; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=;
        b=eUwz8q/b1Gtea9mI4+ZjXIrqAJHNL3bQDQWyzP5riJC0+Y3VW90uX272gLErfuK3XY
         mIxLRzGmSYl+SytZjfMQ7yvVYdkFNP3biZwqNy6cqn9VV4HRVuDt5QbbYfMfUaW+eTFD
         jlcjeI7XJ4dtGB2IFsETbc++3GHyuMw18fboMiNrw94XVIlQ7Bzbck8cvC/glVEuOqPn
         VwHF+6ApeweNMrKN3MI9CBHZyLYXZUrrQXrp15n7FOZWHQyMi8GtuEzWeKZdmKGWiEiR
         SvuCDkpYi9ftTsWEkkrLNhP6zbEyzfWLnG+f0xhau9sXNYxsuPOzCO8PqVILpfXw8PJF
         c+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577447; x=1798182247;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=;
        b=eGlIh8tjjx1MZdhxKHnKIBYI2jWaLAd3NDIFKUXjyWkMTpunJLNnYVQ696xSJIrp3A
         I0mgQ3brqqUNJnRBhuLENrszCtmTf49/wN4t5Dhx48henX2WLPf3Qn9Pwvkgen8Azw1z
         G606eAn20FQsiThTNERE8sccE03kJKY8T5AXXuQ1buknSGpc6kgnDRs6nUHz3z/Hviow
         8/cH6ull8UGk5MzsgTcs4EnlZZImonHd2PLoSBNQzSWTx2jbBLMY1hRfLA9SGytiGy6F
         J/p/1xO0Blpf/s0iJJvs9HHte8pcBv+UVtP8eJP+v2zH2PFlPZRFp69Kd0objVLXt5yr
         virA==
X-Forwarded-Encrypted: i=1; AL+hErHSORJVnVJlrBkGsJen8qqBos70yoJSoIZuYsFt3jNdQtBTtgmovummJymEJIWuXlXj8JYDM2IclUjW@vger.kernel.org
X-Gm-Message-State: AB4q+uGs/BVT8Qnhueyggt73w24tyUB3uEjDuT19MSulNok/kYG+wgkL
	XEPYZ7g+02KvTIb8WY8nZm2R6JgOck4t8NlAtB5qj25aIl3dSp6IWb+dglA8ZC8j/z5zKnzuUTM
	j3RPjVkXE+tnfF5SEotwzTQGxX/oj8DF4mwkuvARco0u8xKAeg87zJv79o2sixddB
X-Gm-Gg: AZFdTZeyWptWio724S2+renRnGSQPFv625TC6Kr4yQHdUkBybQgOScZ2VBGud18X4t+
	EBlpPKSl4I0CmxwYMCofGxR+z1XEbyJ/WE93ItzOTZm2Z7MsLalua+p6biN09+RNU4mPTn5QH4T
	2P6KCQqcoVDB7h0e3pZRS8lrZkhTxgNRjij0zu5ZKmvrNGoRHgS0PG6RvfM6o9m8PxmadKTJkEz
	pzepJSf3JXdx/v6hJyaKAIMKMiC4YPekxN3QdLINWLh6PIPN0nhqJOIYWGCZnq8FQnZFdC6ZRW5
	FRl2evbB9121RZwhaPG4yxmzJiSz7YEdeRzCFy/HmI+crPG58bFO6xznKS7DxHz0YvALZoPvER4
	Pq981a+XqlHxL/17Y3QnF2sMTx9Je8MTuGAbUoV8T4vwoKM7/DxvSsrJL089zbW/1agoB0z2xVa
	9rDOOw/55CAQ==
X-Received: by 2002:a05:7301:1f13:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a725d17a1mr5594115eec.14.1797577447271;
        Thu, 17 Dec 2026 23:04:07 -0800 (PST)
X-Received: by 2002:a05:7301:1f13:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a725d17a1mr5594078eec.14.1797577446610;
        Thu, 17 Dec 2026 23:04:06 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm24930386eec.15.2026.12.17.23.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:04:06 -0800 (PST)
Date: Fri, 18 Dec 2026 12:33:56 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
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
Message-ID: <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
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
In-Reply-To: <179727073298.265576.18304638759878635869.b4-reply@b4>
X-Proofpoint-GUID: rGXm23wdlNoaEPj_kTG3k5ZP3PNFutn_
X-Proofpoint-ORIG-GUID: rGXm23wdlNoaEPj_kTG3k5ZP3PNFutn_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX3YNbVt8tVrbT
 gXRR6foNSKCtZhXPDUp5rmgHp/8HR+tUP1cck/FndbTYaciy4wBZDZHyZ5nNHGNcaB7qzACJNYh
 aiUzwz1yuFovv+y0sW44rSZSf6KjUm5GVn5wb6F8jFPbXd2kOMvEVwko88SKhnrQUfD/CZIkLJf
 ztbTA/cwoyFvzTlc++iIAFvCZ6TpXrDjo+hxoRxXeE73y1LrhMfhJL7JhMwnXs+OYM49/fkOoz1
 lWnkraJyVY2Gl2elPXFJ/S7+kVVyTsKKpAITRO4ttNBCmFHhoS54xq+1jK/4otaHXHcbDfidMQs
 B13osYsDxrVc1xzlwsT8/KWweLd2b6ecHZNa6mnCZNsfsk3ZMtpB6pjTRsRS509nJvM2wODc5kF
 KusRBg3oIJLECDuZ50jVH4nXeIuMHPBrrome33RoHyydkjpZP8uUs/LGpE/4wc0jCXaiHvXKEtL
 ShaFLyi1xSv7UhHIigg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX4PwzXhIujJSC
 ABmztuMn76wNM7h128nprDMpHxyl8IuxoStyC3ema7lHsiSFodLovuIq+8YXGrNs30AqKOVZgI6
 53SYrbe50ztOti23d8zN7i1lOnpTCNk=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24dae8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Kz8-B0t5AAAA:8 a=EUspDBNiAAAA:8 a=FR80wcXoVNK13sH0kZUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027

On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > > Hello,
> > >
> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > > >
> > > > The driver supports:
> > > > - EDID read and mode filtering via custom MCU command protocol
> > > > - HPD detection and interrupt handling
> > > > - HDMI audio output via I2S
> > > > - Firmware upgrade via sysfs
> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > > >
> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > >
> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > > new file mode 100644
> > > > index 000000000000..8700933ba0f0
> > > > --- /dev/null
> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > > @@ -0,0 +1,10 @@
> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > > > +Date:		July 2026
> > > > +KernelVersion:	7.3
> > >
> > > This should be 7.5 now.
> > Will be fixed in v19
> > >
> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > > +Description:
> > > > +		Read: Returns the current firmware version loaded on the
> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > > > +
> > > > +		Write: Triggers a firmware upgrade of the chip using the
> > > > +		firmware file loaded via the firmware loader.
> > >
> > > Other then debugging, what is the use case for triggering a firmware
> > > upgrade? It seems to creates lots of complications in the code and exposes
> > > and race conditions (see sashiko-reported issues). Maybe starting with a
> > > simpler driver which loads only at probe time would help reviewing.
> > >
> > > In case that was discussed previously: sorry, I didn't find the discussion
> > > after a quick look at the (many!) previous iterations, can you point me to
> > > the exact thread?
> > The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> > firmware post-deployment (e.g. via a distro package shipping a new .bin file).
> 
> Sorry about the delay, but I'm still not sure about the use case.
> 
> Can't the probe function just get the firmware from /lib/firmware as usual
> and send it to the device, at probe time, before the device starts being
> used?
> 
> The distros do take care of upgrading the linux-firmware packages.
> 
> What am I missing here?
The LT9611C MCU has internal flash memory — the firmware is written permanently into the chip's onboard flash, not loaded to
RAM at each boot. So request_firmware() here is not the typical "load firmware before device is used" pattern — it's a
flash-write operation.

At probe, the driver checks the version stored in the chip's flash:
- If version == 0 (factory-blank flash), it provisions the chip from the file in /lib/firmware.
- If version != 0, the chip is already running firmware and there's no need to reflash — doing so unconditionally would add
  significant probe latency and risk disrupting an already-functional chip.

The sysfs firmware attribute exists for the upgrade-after-provision case: when a distro ships a newer linux-firmware package
with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash via the sysfs attribute. The driver intentionally
does not auto-upgrade at probe because comparing file version vs chip version would add I2C reads and complicate error
handling, with the upgrade being a disruptive flash-erase/write cycle.

> 
> Luca
> 
