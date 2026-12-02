Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187630;
	b=LroPAJIe18OP2uSlN2Te5+lLFBK5mTO58K1kWVFs5ihBHZMSGEOoz1dqLu3ir2OzaI7F
	 xCrJo34JIq20ZKT3zf96d1cl/u5XqFPFqPLJfs5MYvMjUvcC2xsW35nayAHerLn6XO7io
	 f2bbn4oQ3uzOgXbEJsFrI75Y59ED+kNLoYt/2+G1/L+hfxjDrgq+i1hX8hXz8z1KlS8vC
	 zJKheBwMUeFJKcvMLVuqUqxePnBYQQHCODvWfBsD7M95g2tbXZ3HbcPUwIR5WUHEQSgGn
	 he6twEJdoamUYzDGm60KO9rwPRqZSCiFQVVdcAqN29NMxaf10LtSWC+ix6qQ2+XXBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187630;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=LM1mPkkcIT2ag/pr/xH7MBo7mUi9zRAPRBEOPvnaAUE=;
	b=4eCCR05pin17FOEZhWk3CYSbY0Tw5dr4jmOc1ari5VDM7mze3NqVqhOKDXxGC9bJYAw3
	 3t3oX9IKky38tHlZ3je2N0NYUOapDFmFkhgq1t0Bs2XFByjM0m0RrkLTozT4PioRx/r1W
	 R9AhZ+M9zr0tHzXyJ/WTg88YrwkyqoDU5J/m+C9j47fqOfW3BD8PMJvOdrlfk5I/43bVA
	 iKj259/m7MMRRMZFnxp0tlPjCgeh5l96HZXhjWDYToWvBoIsfHbT6DfyYn+WdmO0xi1nE
	 4YxLtcfLAgoIv580USpB62bejmqNARTvyRHQxGQ3RAlMrAA9hFVgXlnSwHXzm2Yzdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AluAe8ZJ;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82DC606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AluAe8ZJ
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38190551625so23536061eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187629; x=1796792429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LM1mPkkcIT2ag/pr/xH7MBo7mUi9zRAPRBEOPvnaAUE=;
        b=ZGrR7Nb9vxg4xKjFtfoFg+sQ7U2SpsMumXGVinme2o/3kjGDpTMyCQIE0Z4bEHhgxQ
         b+yIcyFvrz8/FdMk+lZkN0crmX8Lt5hjatDvW1Ep/5+rJYAvUAs6NPjD00c0HIsGoZey
         dLqFRowxoQSeh5qa4trYVJJkXDozTOAByWncabilTeHh9XewbB8Ga/EJgarkRTclWNuU
         ZwX9W1usmUOB0TZT1Q9jLwNEiuCRbhWamJTysR0zbRGt/UTfYPccv2liej/kO1m4bfCP
         7397oX12VBBWwLXQMC4+lnQOt/QHaIa6zM8+gXqJm+BEd1Pr5OFNN8OqkS6GtUieyWRr
         jnVg==
X-Forwarded-Encrypted: i=1; AL+hErEdoxQhpL2tbhUhmS8yjRIr71j5k2SHj9fHnhzF9GpXJuq8fHcPGNxOn77CR7swxfq8pmPwdhK79jch@vger.kernel.org
X-Gm-Message-State: APuU4Z/nHgxzlK0Pn7OyCZSMXfei9WwUt4Llx9V8BDb1kzj8OV2bD68X
	cbN8OcRZyXuVwVa+svK6p/rbCBiANqZAPsVTQpeiiZDk6bn40YT/njnYm2/sivOFag0SNAfjOCj
	JCKfzojBhIIduDixDWScJQj0GB84S5Oz1ARRM/RMYOi7jxcUmIIkm2NB7hyJdK7rqsoPybVGSZS
	kLKTehScnyB8HGC5Q8HKuO7mACsK81zyclDOE1ZJg5WA1Hxr6imhPk3ZOFXEmjyQOTczr5fWHbY
	9eDsgdRTwYMzo4s3lsXBA==
X-Gm-Gg: AZFdTZdHRi9UGOipSyL354cxvbm0g8oKL1P2g6Fx8+1biixtWRJo1DSuE6l6ogPnTQz
	3IhynU7RrKxWd03h1bbWUiwZSLjdG7AEQHGkppetoJdEk7tr4siYF22J4ZX43oCu6JI10IRcDfR
	jkFD6chepJUGATMqV3UowNwdc9hBv4sBe7AEZZ+9RNnM8Crc4YzbMaPc3eE5/9NQfcJueHVMiVV
	X/i2gBtBoAjuOmjEoEPpNccg63hG16mTf9R/deBRqvUn84p5Y1n84j/mJQ3leWW/5K759J3u7DV
	iKUdqBuXdbYYjlFXb74fCwd4gheMD2vyHJl5XWxm6KaEY7lvA0GRVp7g57CclGcN9ST/LKh+0do
	JfU60iKAcJDrPPqNBxuKXCljVRWCAl34Koeg6JFxAenKJ06pQT0puAjBKpXpSp1HYQmjsHhQlqh
	5A/LPRsdsfhfz0Nc+huXjBJUUyHHBKXoCPQgdN3D1+
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr36673319eec.10.1796187628320;
        Tue, 01 Dec 2026 21:00:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385665f2112sm6429343eec.6.2026.12.01.21.00.27
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53661e036a2so212815881cf.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187627; x=1796792427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LM1mPkkcIT2ag/pr/xH7MBo7mUi9zRAPRBEOPvnaAUE=;
        b=AluAe8ZJXLKUDpu9UJOneyN1wjTknaqvUbcajV1LS3UFdpKEw7J2SR+aM8PKOw1WAH
         CDx6Ag44F1jiHycBTh5zExIVQiED4ZkZq0xjtFJ6om4pjbEwIM1F3QVHMnMZrjpUJe6v
         fYeLCssIcoLEHzu34zqscrr+dZH6fJwC5GPO8=
X-Forwarded-Encrypted: i=1; AL+hErF3tkw0pBBFXRe/4FHjD+CvxGdTHEOQ4sONLmxkrZ/r6vdBOkS8M6BeEGpEfwaZKCZDaocZMpsbcMys@vger.kernel.org
X-Received: by 2002:a05:622a:2613:b0:55c:fa5a:b233 with SMTP id d75a77b69052e-55d76adeb7fmr782086481cf.43.1796187626928;
        Tue, 01 Dec 2026 21:00:26 -0800 (PST)
X-Received: by 2002:a05:622a:2613:b0:55c:fa5a:b233 with SMTP id d75a77b69052e-55d76adeb7fmr782085991cf.43.1796187626366;
        Tue, 01 Dec 2026 21:00:26 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55da87b3ba8sm227670851cf.1.2026.12.01.21.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:25 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 02/22] ARM: dts: BCM5301X: AC68U: specify switch
Date: Tue,  1 Dec 2026 21:00:23 -0800
Message-ID: <20261202050023.4062485-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-3-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-3-rosenp@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:42 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> having to handle this in userspace.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
