Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356658;
	b=EUgw9N5Ic3UjVyjLTotBzgO6UgE5TEgordtFbNsi2mxPXtMCHDXGCyLl3XH6qNR6ZvPn
	 3Mirzxd1eR3zoctf16Md8oSdL9/69ax9IeYS2IDrhK4HbNZkUwf61OBvVbZh7ymnsC1Xg
	 qIibCwsbvTeqgeH+VbWXb/WTXpLi2gTiuqvBQZx+yKMlXjuDX6yF42MIJlx2lgJs82Qg3
	 y54tDkzThOoEPZ48SwvdHCKO28kOIEVh+lRWyDmm9qaJsriXWaptjllTXDsLq5FVWIF+T
	 xytHe9Zpc4SwRbQOopngtovY+aR9HGaa5IExsecBYrcTz1JqhkWv7xv1pLpKRZr0hgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fm7Y6So17a98wgfQ7STFyzOFtKuGS16QiBnMYCvcako=;
	b=CQIz1g0axZCX44foB8lj51hgpIsSjL0xYdCzTWKfyQNVbxbcnlcJUyApQLgaara8rzh1
	 oH+/hNvuwTySKGmIjHFMA1+Gwx2WKRMbXhZYk5zN/OzYhfosjB/ZFb2iq38UtegpUCIb1
	 zmsQX7X3fBce+Kmi7mD/M7TJdT4aLST4FY+y3UaOLEYGbFGlZMIZrz58y0lB+H41ANw1G
	 0QGN9IpnOwGmpZ20FqdzuYW9NewDeEEHvapzI1Bf4079I+NIuP17152R0YDQ0zFi0fiH+
	 S6htKsbEoKybYQLBUjd5RJep5Vm7UQ67vjFqaJtQejI8VDftn6Yb4etkAKz2Yo1u8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LB1i2LD;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83446606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83446606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LB1i2LD
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so10472201fa.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356657; x=1797961457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fm7Y6So17a98wgfQ7STFyzOFtKuGS16QiBnMYCvcako=;
        b=0LB1i2LDankMOARRocTO8o+zZJ/DJo3yHqdmt2hWVH3arouAHPHYwm7g1fDmmseyCl
         VBEJp0oRAAYZ/lAHTHgwuntXt8FlmProJ0XaKbMUtAbsMH8b1JM2658RULRzzRna/H5w
         hFOB2D3eFiXTrpmzAbHdQhmOiazAb4d7Z9NEcvfvw901ibCDEHHSb/WlFMf/GDMTLFDN
         1QRtYIsdLkqYBo9Q2GHHWEkQ/k3O73q84gQosY0TuJvG7ARJYeXw7oRkZR0AcbaxLeoY
         xVDwyIpomuYSRo6Ip/MWa+V5SUSNaMb2nyhnmt+yJiPZ21j4QJZsI1r5T3LWPDg29fRU
         kGKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356657; x=1797961457;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fm7Y6So17a98wgfQ7STFyzOFtKuGS16QiBnMYCvcako=;
        b=KNJQNkZdG9Sv0azg4r3Fb0KPiaXtJOlxker1QpcHE+tVCSfAGR+VbtBfWYFzQ+tMz9
         Gt10UpiM7bDtX0kuBVvSy1kv0V5/pF37KG3GeVrX6u3lIRtrpSD+8/Kwa4FZsYuEJCWq
         HMpppio2EQJvF8hf9uzZaDbIox0kGKNdYf82V31IQHQ5pMdeeWARkNMMAagM1XjzxNKp
         BRZjSKb8vnwGQ27XRJ8b/5YAbkh39qnR/kK6HRtZ+ZGpfHmOv4aIqqMs8na4kfJzmqDF
         v6pTqShDnvXcvQkDNNE524DSX1O6R1sb/gF5jixbBYgWGDbPVun8l8AiIEupSMuHXf7v
         gRTw==
X-Forwarded-Encrypted: i=1; AL+hErEnYaKe9PKPp7ILQe8Cc0V5QbcG1S10UOq74O73XtJcP7Z7VKlQo0Z3f5nO3s/56aHSggmJK6MpuydL@vger.kernel.org
X-Gm-Message-State: AB4q+uGW6mEiNpP2OTb9O6LJ31Oed6psgBGVfXC8429Y0e2BLI0uk+tv
	n2ex7LVqUatEuNb0maCALtn/sUbn7NDZFSfAmYPMLQa+F23nFtCCK9kc
X-Gm-Gg: AZFdTZcWF/Zg9NfdbSiqp0BIY25BwtXUKIh16fFTksEapBZJEWLosnQVpvKpo9guRo7
	Vt1X5Cv7DvGFXIHFV+ThEq6h7PqOABlwRt+BJ4gdq65b7QFrTj139qQJB1e2oVgqdPoqQ/fJa5g
	djfekg5s9dG2rzgpTvm+c3bXIxz6UCUbJkhENNgMufMp3hfmlhJCqZKkWefAaLV5HMei4Ul5B3i
	QZ1rT1QKrd1WYXOi9hwX4JI7K2agiVoZqojaYLX5ldib+012yV9nMECgkr86UIf5ejhGljUoO1d
	/DWbaG/IL/oM4SFgm/z6iuYxE5kfwYWmvclgv8lG8lfCLaTlpsd9Ohq8ecSN2YiwSfQMHHBOAX/
	BUA6UWavt3v41zx+C1dly0oZDWtJUeM4mIgH4Tlp9uUmLLX9/qa/A0kEqFp7j+Vv1Vq7s6VEHpr
	t5dBa8so1LUhj9/yOoIHQ7MTC+S4VRheYerSu5FfugghSdshgZxKh7Ds61nUYWVJHdepl/QhiGC
	us4MjwKAQPsGyWykLE26yZUU3EJC/ofdqFchU1qT1IOECRMRc+6C97Xez3IT+RZ3Xr3y6YXYTsn
	GweZmGjUGQsde3lAWusQ9VVSnvbyXjieQYELXMmKvz/Gl9HkXreYum5Chiet4nwLYkAtqZ4wIKM
	k0yfA7SPfGw==
X-Received: by 2002:a05:6512:1cd:b0:5c5:1960:deb2 with SMTP id 2adb3069b0e04-5c51960e412mr2223409e87.49.1797356656417;
        Tue, 15 Dec 2026 09:44:16 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c6a3sm613790e87.54.2026.12.15.09.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:15 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Tue, 15 Dec 2026 19:44:12 +0200
Message-ID: <20261215174412.18296-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com> <20261214102017.132957-1-artemmartus2012@gmail.com> <20261214104358.138226-1-artemmartus2012@gmail.com> <CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Hi Phil,

On Tue, 15 Dec 2026 17:24:54 +0000, Phil Elwell wrote:
> Yes, "brcm,bcm2712" is the compatible string it looks for. It makes
> sense from both an semantic point of view - C0, C1 and D0 are all
> flavours of BCM2712 - and from a backwards compatibility stance.
> Otherwise, "os_check=0" is your friend.

Thanks, that explains it.

For mainline, the D0 binding dropped the "brcm,bcm2712" fallback in
August, because the D0 isn't compatible with the C1 at the DT level
[1]. I'll follow that for the CM5, and the cover letter will say that
the stock firmware needs os_check=0 for its dtb, with a link to your
answer.

[1] https://lore.kernel.org/r/20260810-versatile-hissing-koel-7fd6e8@quoll

Best regards,
Artem
