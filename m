Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187652;
	b=jrf65IO7MUJSWC/cBv9q7tQ0NO7GXIr0XMMcb4cThOoPLFUqD0qIr9Psn8VCOu0PQ7gK
	 fASyD/Qyif3SXo/xmBiVSu+DLpKG+CGnvy/JFZknCCagYKXM3/fIsyyXs3SxAFtMvx3b1
	 I9cO1w+pHENpSFPWxzoAB3WznRuUZkWHpMMG1zrZaIUeQTOenAYCiPkY0NXWDcihEk8Gk
	 R2SErEKSSOPCimsmbVon3MV1Agd6FDYGQ5Abpu33x/8XNrm5XpXYjMvT1dUivgb3QNdqU
	 Q2EP1+PB6+uVQ/ftYmUUOtIzeQtbYmK4q4hyvW5S0WwUiSYbel1m3C8oex2/44wvqBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187652;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=NUO0f/Sf2Vu0HVfCyavYhAcsvWu0yjJIMHvH9tpjPrw=;
	b=eWuOsVgiS4alkzUz54NNGC2PAyX5RRWVjVoSHYRa/saJoh2uvygwB2YfoxUnWPq3/ruZ
	 hUFyXbjmRR2jgVcVf/ImxIsk/2YJD71LbbcNk7/VlFioJpfgrU0Qc2fI2/h22yMMKZQdj
	 BS3LZEBe6rirrYIRW5e5zbTNJ2eQ6EPqRQOay7uQXjk/GidNS6D/4l2+glgH6y3Z4uFO/
	 /3BsPoxDep1RwZYqcqUg02QA830Zvk8vLYkyPw/10tQ3TGsXCof/YEzETnXnsuj7VggGB
	 w6IllJWz6XiIqOSF18ycW/lpr/3UFZmkIL48KFn4KUSdROjiA/hnFFetzC5N6YThXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EElbQnBE;
	arc=none smtp.remote-ip=209.85.222.228
Received: from mail-qk1-f228.google.com (mail-qk1-f228.google.com [209.85.222.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCC7606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCC7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EElbQnBE
Received: by mail-qk1-f228.google.com with SMTP id af79cd13be357-949657a20d7so1121838585a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187651; x=1796792451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUO0f/Sf2Vu0HVfCyavYhAcsvWu0yjJIMHvH9tpjPrw=;
        b=t/+oBHFCbliBCdPMtNCLJOAMPq2zQoyzS/3x/eHXA36aF8MJwOgnhWXERL4n+ofVD6
         kB3p+dqjxnE5fFWdEjiaEN9KA95SQOcP1XIFc2lvrmjNHIRv1zIDBUMQfVGIdDoYeZOt
         DkmVtIZ+NWLyp2FC0r+7wYxjyVNUPw46Ydw8gb+OYDvCV5rW6BPu/n9HoS3MuC9lxocs
         R+zPnWkQ6viufzmunmOO7AgMFBhngPpkXmbPPezrNE8BdCCfX7rz0DKpUvkNFsLKqXGP
         JFfPtpDq7KotD8HA++Y3QS5fHSYi6dbzeaIPmwPRld6ys4nz1aPaA1FWaIRnMDb5Sdy3
         bb9Q==
X-Forwarded-Encrypted: i=1; AL+hErHQSuhSWUZ0DGhRJx22hhrmi4gZzL3mTWKw3h5if66bgRLPMaemvXysltGlOD8QupuoA1sYCDcGoXuf@vger.kernel.org
X-Gm-Message-State: APuU4Z8UllLESYLkkYN9Ei7iVj0B4t54PC6ccOM05zCxLUSwlmS55Rdo
	vPtUoA4AiDIkBvQEyBrBkpEVsQ77kC8rtM3k71B6YXSYyOqSbmsV+JYKuZl21jyHwph/NhjEMYK
	o3x6FdfcT/qBXSF+PwUfkYdBBR4L91z23YzblCEz3oe6yXjWKCPxoxILmdWvksDXAQ4bl1o3fbi
	1lFkW0JuBJPezGfoDLi+idfRNCnC4O12MvHC9an+tz+49wXIG6+pmyZc7jECR4pakn8hwh21IxA
	sKyb3KuwAwsepSeB0GipQ==
X-Gm-Gg: AZFdTZdu/cdzVbk6x7kE9RYnUehbld7fs2SGfnrSdpwb597mPl+nZxGMuUDj6R8i7Yd
	bffV6oerexs6pU3/YT3IrcDlMnDEc+6qa677JPfS4/xTbfV5xp2lb80mL+SSgCC6RGqQnBMOsDv
	rnitQbDoAg8DQElMW1eCAMmxNzqxqDAGFncb1n6D4brAVGz7ScZb6niTM0IlULmDj5PPaa2TvyF
	pn/JiFXoQ17sFerwTloV48GZdz0BjN6Z9cXMf3YWuK5ps4fiOlF30NMf9cUx1byMaQfEiMc3sLD
	jpdCno/zATJXkb1ij/sSTMhTcnGMvkzU4aKu4rLeYOClpracDcVGDMTHhkD6BWfw/NCeMDf0pQP
	8S+YvkTAl8h6mHJ3Qk6SX0x2l7Ra8frVh69dNOZ8PtEkp4nKk2etbniGWVUZYyW/tbeenv5x4Nt
	vKwLbs0ebQfkhClsk11bqUOZsU/CaatKLitUfnpBZmz24=
X-Received: by 2002:a05:622a:2447:b0:55d:36a7:81c2 with SMTP id d75a77b69052e-55d768a4a0cmr751154491cf.5.1796187651058;
        Tue, 01 Dec 2026 21:00:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-55d7884d3ddsm2249761cf.34.2026.12.01.21.00.50
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210ad74fdeso203124606d6.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187650; x=1796792450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUO0f/Sf2Vu0HVfCyavYhAcsvWu0yjJIMHvH9tpjPrw=;
        b=EElbQnBEjPr8XMfVgO/Qdpo8DrpIlqF8MJ7I7zg2cavH8jmOlelNd2mzSmDavP6dIw
         iTp00ZT2gFQdRuku4rgcH90Tc+Lq7qmwOEH3NA5tc98wUgO04BoU2QPLpKLYFEl88gtF
         NgZFD9Sqb383B5P1jX2/yrhjrXHKWidTjcd2Y=
X-Forwarded-Encrypted: i=1; AL+hErFIiS07pbvQ3SrLsMBcvsCK8+OdqLuxFc7QR0Jvy/o2yw/GOILqyhmGxhC79bItwid0wL3HvcZFD29C@vger.kernel.org
X-Received: by 2002:a05:6214:628c:b0:921:1336:761d with SMTP id 6a1803df08f44-92134b4625dmr564436636d6.51.1796187649714;
        Tue, 01 Dec 2026 21:00:49 -0800 (PST)
X-Received: by 2002:a05:6214:628c:b0:921:1336:761d with SMTP id 6a1803df08f44-92134b4625dmr564436046d6.51.1796187649043;
        Tue, 01 Dec 2026 21:00:49 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm240498916d6.24.2026.12.01.21.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:48 -0800 (PST)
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
Subject: Re: [PATCH v3 08/22] ARM: dts: BCM5301X: phicomm-k3: specify switch
Date: Tue,  1 Dec 2026 21:00:46 -0800
Message-ID: <20261202050046.4062981-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-9-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-9-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:48 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> bcm-ns.dtsi specifies a default layout that is not correct for the
> K3, which has three LAN ports and a WAN port on switch ports 0-3. Port 4
> is unused, so disable it. Also allows setting the WAN MAC address
> properly.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
