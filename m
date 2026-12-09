Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847904;
	b=IlrHMRbIsGvLOQsZRwh8Bk9CfbL66iWHm02aGrXuYQVUll9EzZJ8/0rHOPb1tj+MICSj
	 zP+APcHWmTlOOUTBoOr5K6bPpxlgM8KKDP98kNeg8NhmIdb0S/ru4Vq2Y13rVt531ATYw
	 Zr8Zq3Hm7yHHtWyvNd3Nx3Zl4sNOA0spLQ6HbFXEY9hDjiwl4t4vh99bzs3Tav4WPglGe
	 KGOmX0J9JXqUq9SaT6i2LlFzv4/uxyYcMaUXPxogzPBTbj5x9CSDfEvxRcjExclzSfSHl
	 hYMsLcO2nQqhkPvy8lMoGzXv8lHRXyiPojE0rlUPeOMyoEp4f9/Ro+CHWut2DYbwP5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847904;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=LDiYiA1/TtIfUu6rk7IVRzDznJaT5irbPl6acpnQbY0=;
	b=blNvUky5IXi/itfBSOSDX3UemryAFrfOWI56cv2wTGJ49I9oWmE5yfgteSUHpF/0JPvV
	 R6s/7xkDo6Ao4ViOWLScCF8M7R3NsomlaV8k15CziB6ATx8XDAHTV6vEaFAoTxcRJpEce
	 c8HAJ4+HryZxLjeOahawwL24vuVTQscMH34QbJZTOEACiiKB1KAkVxiiINK6GkciwNGuv
	 rQDakaaW3BDmCHL41eVEnzmp6qQ9bYecX50rMli5whbrycWm8+I2ENPcq6nvZL5lCZBQ2
	 R/3HwST/v207J72+pkQjtZ3vNKC/rbAKvg/RwchhxhyWCFGjrXl5Alq6FSm+sDWZ9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=G0PZoICY;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC50606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=G0PZoICY
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e647b688a3so135338b3a.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:25:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847903; x=1797452703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LDiYiA1/TtIfUu6rk7IVRzDznJaT5irbPl6acpnQbY0=;
        b=0FeoVp4/n2CCzZWlVjgGicZHEyAAHoNcfJNzIGnIvWLo+N61khO6bu73UyP6ItCdEj
         EkdzZO9I0YRnzyotVSK+quOcKlsTeXPb+TeCddekcDR1ty+B4kN2Pi9WsbzOKPj/iN5g
         Ob362L4JXcQxj3sP8vjRPW1hzhUtgJn6WXhqFGm+x/Q+1Hd3lxfiV5SpjCGlcvCQVqnW
         8R3UrAOuNVXhJv8fOJYzZBn5DA3AQUB27SZ9IIdskSBENGBXl7FXqhr0NqaputNswrtG
         Hc4aNY+9wyyOFKIEqEnBB6LXyBp4uv2r7FT1OcgK/UvoDJH62dVnoQPim1MiOUYDTGoS
         x4mQ==
X-Forwarded-Encrypted: i=1; AL+hErGqmfm6/+9NMlI1xSizJiKf84n+2yw4OeerQue9MgbZY2fpdFXA/Sa4G0ZWmDVAOjHky9IzK3wq0CRm@vger.kernel.org
X-Gm-Message-State: AB4q+uH5HmHKE7q2A81u9MfKZCAvSM5jJ/FCniIX6+zMtDKKVmwpmj/V
	SUMtLwGxhwD9Ys23Zj2vAi5/reF5vdARHUh8AMD3TFwmzK/dzVgCSA5QM96AOGn1oE1FLfhMgtl
	DsIe6zQj36V9sCfyoMG7zoM97WYS4QE+m0UPO1G0CMozlU+ZeJcWJEDu6nkeIzvMV4QIlP2BlB+
	3q/0bZ8NFoVqbWSUyJvQMhqCoFJxC6SG8b6VjMVGeQScyZiD5cgw7TLWx6dNj2+KIFfguJrixZb
	46j4MLJJyaCQ6G9xBrWPg==
X-Gm-Gg: AZFdTZd5WgZsgNlEtWfZTJxLzUu6Y+XmA8Rjt/7++dTD4oPAcjzDKJYQ826+HxXl+it
	BZFicAkHSgZTqGzVaKjTC9Eebx9M9d8SygSLpM2RotCcS+3GaBQfG4X2BW4m2Ss32AtnCktyH+U
	Zj4J5821Srte+16Xy3za8iFkSL/r08k76nSQnb9mPVCdWEke3/sGtJwRmpPGW6CDdzQ9EnF4Rt/
	3oQqTURjonClSqjxRzb4k0/QvX0ayIcYAyzDX7lqqShStc5GxfYVuWkadOghBFDsn/hQyua61N1
	pCEAkTNILcOosdk0a0ciqmLebTe46BaogtOuDYsn8uYzRfG275fQL+J053sb8+8s+HC+yERtU+U
	dvSwy0DVD6YBadocZaHer4fvbpaOVO7IdMC1hjvPEq0z8QZ1YaVTzSMBhDNONlM5B
X-Received: by 2002:a17:90b:384c:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b89cf97732mr272157a91.20.1796847902894;
        Wed, 09 Dec 2026 12:25:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f9465d8sm51364a91.5.2026.12.09.12.25.02
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:25:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b55745994eso145873a91.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796847901; x=1797452701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDiYiA1/TtIfUu6rk7IVRzDznJaT5irbPl6acpnQbY0=;
        b=G0PZoICYlXFFZi9het5EPAp8uar8IS4U9n6vJy9aEKi7fnV5/A2dSKdOhNgCCMzhDJ
         S3WOXqz3ZGlMEHPV/S7r1pYl8iUS+z7+ol++SEl4T6/dK81XElpSgwHwCM0n5BE1EBW1
         MEvxIPSnOPtH90cpk43mzTtUwmNTPdZgI9xzU=
X-Forwarded-Encrypted: i=1; AL+hErHn7pYE5u1iXX4H5Mg5OrJ2i93UrjG5Sg6HJP8LmqWRMckU71+8cGVHrZjmZyrYNHiSR7N028cELRVm@vger.kernel.org
X-Received: by 2002:a17:90a:6d90:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b89cf62a3cmr222216a91.16.1796847900959;
        Wed, 09 Dec 2026 12:25:00 -0800 (PST)
X-Received: by 2002:a17:90a:6d90:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b89cf62a3cmr222208a91.16.1796847900453;
        Wed, 09 Dec 2026 12:25:00 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f7459f7sm131429a91.1.2026.12.09.12.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:24:59 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v1 2/3] ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
Date: Wed,  9 Dec 2026 12:24:58 -0800
Message-ID: <20261209202458.1100818-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207210426.70691-3-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com> <20261207210426.70691-3-rosenp@gmail.com>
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

On Mon,  7 Dec 2026 13:04:11 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Port 8 is the switch's IMP port and connects to gmac2, which is present
> on all Northstar SoCs. Port 8 supports all switch features, including
> those that rely on trapping frames to the CPU, so enable gmac2 and its
> CPU port in addition to the existing port 5/gmac0 link. Port 5 stays
> available for traffic that cannot be offloaded.
> 
> Requires the addition of an nvram node to specify the correct MAC
> address for GMAC2.
> 
> Also specify the WAN MAC to avoid having to do so in userspace.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
