Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295076;
	b=ZhsA+w+fyogEHBriuDteEPo9MoJD6bAzgqZSPs7kuSpPlXH4KdReL6FKc3YrLcS/2sng
	 lGSOhWse176cFe/w4fcwXXOkBt/PY6TJlFk9TVIVnqSqz3INxt3QYOQ4SLEsFAkXPG9yk
	 DGGSVYRXeAMZsO4OG3aSG5S+Qh7tuij1du5yvYZm9CMaggUtNz07P9Mnvi3PMVJvaTgzd
	 j7k0Rhy0DHMfkk9E39+d5BWxAPZgcw93RRJD+Ll+I4wBkrAjQtPyb7gdjQ6yuyBxBrof1
	 4uUXsbv4zIUPUi2mbXjJPDOuHn2mUnMmLy41WSAjNIUtPE5XodC/7xqI66NkeY99YgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
	b=161BQGEefEiLymqs+wWD9vB1NUMsFZW7EpZ4Znu8u9Ah3fVp+HLJyAf/WUQrppUqmm/+
	 iFKWvlPtEtyW48FO0xjv4XHj+y/TesHnznARaXfkzF/07HhbZz4T0Y/5yzRDepKzAwMFa
	 wyXYZVv2yRy0W19bRi2szVXV711Gb7S28OazVW06gkZhhLWCpCMW5fj3P+IAek0OzjMVD
	 HViVvgM4PA3/rfGilmAc73ZyVkfwVeeAqEnOKhZSua9hME07Nx9yB2ZAifinYy+CZtUEj
	 uzCPfQXY1c2NekxRhbHw0TkJg4m4L/2DBYGTvfgrZTuzKILnlE/vDYctqTfOWO856Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J0Tg4yOB;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82EB606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 14:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J0Tg4yOB
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9243e459b1aso55908166d6.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 06:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798295074; x=1798899874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
        b=J0Tg4yOB0qRx+b0m/Pkk5rzw/LDfrKt9kBUEKMJFPemsH7ND6ifELgrglEDQWLPYt1
         Nbzha/Yj62lZVjMVncPb0Oj5Pdr79gUpRiOJg/xEqrnT+ngKa1FNnSsSLc+WFNCICp/9
         cSYPIkFQ5C2mCMN9x/5NYpbUp3bB3N/jlMPaw9uT4K5RPfrQile//nwpNTC390dFJclQ
         oqSVPhtd1h7KJ/xlfqdQYISAm6Cpz6wL6vRanGMe36giT0ht1Izv7Ln5QKwm3KzHFHeu
         yA9zvjRWjQYWBHwPJahn8tYj6dsK9zSjAW2j/YrCnevFeVKdNGOgZ0npf2dVqBIkPG4a
         kKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295075; x=1798899875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
        b=lCIpXPfaBPtD3QTsVJ6gx2htRmyLxWjE9ycBJeJABCKvI0WmFnt7a4DZA5Q4tfLYrL
         8bLS9lptlcq3ix0FbCtvwoc7l8l+t5xn2nZ5PjDirsb572CSYqIilGXxqj4f5lb5hEAU
         r6qDOT06zqFvmKtSklh0li5FsZNvKH5RMOzqcpc1V4+K5+cf1w24vOeDlW3XfbGQ3Rv/
         sDCdmZ1im/oya1+T5ScuaCntznbaMcObeAt6Id4Sc/lbiVrs7DSdRbPxyxwvhIGbfUMo
         s7/5LpUIePvGUCFDOZlQy8xOIZw5vrttWaE+CBS85BNs+ZrE5tefpbQSwI9VQ8HLW3lf
         d4BQ==
X-Forwarded-Encrypted: i=1; AL+hErEZjI8Q5W9cyO0gUIKaG/tHyv1DpNz5y+v2BUlv0mnCfOsdufco5xlosyyp31FRePaJDrABI0tliAjO@vger.kernel.org
X-Gm-Message-State: AB4q+uFIG4CAExNq6ZnzyueqcdDiopufLKpNEo1XDT0U+U8VBxcZiSZ5
	GaUwDYhYT7+c54IP5WuzmTSZW2mNTcqM/o1wr1ENyTjA/35OffJbB5pawTuWRNUGvbQ=
X-Gm-Gg: AZFdTZdzKy9sMEo2ffRWz0wV1pZXcixmrrkzujcZAluib46mrVt3MQkCz86cd3lkLru
	L/v0Hd2nPgmCyqX+vAiYOsctD0P25sgdnShvIXXSRlEQ4578lM3NHmILSlsRiMiWbIUoU9VKBiV
	t1wXj0tosDDJ4lyvY5QS9rZMdhwNGY4xn38E0Ae7WrJOt02vXuvt98ftqQQ9v9qX6h4AGuOf3UR
	tnSIqT45LPWGzKtfPNoPkUAy3+XCy35+Pm/RadmXVlVyRxT+fg7QSazzDUYG0ygv3G2+c6m8kuh
	pYd7K6hEqT92XPXJKMUOPW0FlQw6iUebaHf0507aTY9gj5A1ZEGf2OwOWRfCViX+Z9da9r33jYS
	pgWN+d6bkihVkSmFm9TD3aNUtRBY2o6biLThFK+Lor2dphHZtJheqk0eoQg8LzCDXsX9qkcDo7P
	HM7hbZG1C8fT5bpMCgQaOOvbstld8awJI8uEx9Rvj+JvIzDm964kPqibsBCpQnM6xyhnmalozSs
	fJnfGLhWugkL+RPLr7r13A+9zarMWOmuiLcnVwmsmikKYLqjlAvFflAIcQMDmM7jAHa+hYALFTV
	aF1WY47icMnpsExwTedi2Y8j8Lc=
X-Received: by 2002:a05:6214:8348:10b0:924:9e7d:185b with SMTP id 6a1803df08f44-9249e7d1a14mr158397056d6.24.1798295074669;
        Sat, 26 Dec 2026 06:24:34 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm182383556d6.36.2026.12.26.06.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:24:34 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: wire touchscreen power enable GPIO
Date: Sat, 26 Dec 2026 09:24:30 -0500
Message-ID: <20261226142430.6112-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <js9cgnIV77Amw1Mj9LiufOPQ19bKTj7P3x5uC6gaRpK84KnqEkIlMbhIUfXR32Ik7atr_rg9k-BnUVxuBKIJOxEjM93G1w7aiAYCmRU8bg8=@vinarskis.com>
References: <js9cgnIV77Amw1Mj9LiufOPQ19bKTj7P3x5uC6gaRpK84KnqEkIlMbhIUfXR32Ik7atr_rg9k-BnUVxuBKIJOxEjM93G1w7aiAYCmRU8bg8=@vinarskis.com>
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

Hi Alex,

> > +		regulator-boot-on;
>
> Is regulator-boot-on required here? Confirmed working
> without it.
>
> Otherwise,
> Tested-by: Aleksandrs Vinarskis <alex@vinarskis.com>
> Reviewed-by: Aleksandrs Vinarskis <alex@vinarskis.com>

Not required: gpio75 is dedicated to the touchscreen, so nothing needs
the rail up before i2c-hid-of probes, and dropping regulator-boot-on
also avoids powering it at boot on non-touch SKUs or when the driver
isn't loaded. It was left in taking after the other fixed regulators in
the file (and to avoid fixed.c pulling gpio75 low at probe if UEFI left
it high; though a clean off/on cycle via off-on-delay-us is harmless
here).

Thank you for testing it without regulator-boot-on and for the
tags. I'll drop it, give it a quick boot/suspend sanity check here, and
send v2 with your Tested-by and Reviewed-by.

> P.S. Just curious, was this tested with or without EC driver?
> I wonder if EC kills power to anything else besides touch row
> when entering suspend.

With your dell-xps-ec v9 driver (I sent a Tested-by on the v9 thread
with the breakdown as well). Adding dell-xps-ec on top of the
clock/sync_state baseline took lid-closed deep-suspend drain from 0.78 W
down to 0.60 W (-0.18 W, 29-min run), and adding this touchscreen patch
plus the qcom-rpmh-regulator initial-enable readback on top of that took
it down further to 0.435 W gross / ~0.37 W net (8-hour overnight run).

So the EC isn't cutting the touchscreen rail itself (or the unconsumed
PMIC LDOs); those savings stacked on top of 0xb9. I didn't isolate
whether 0xb9 gates anything else on the EC side beyond the capacitive
touch row.

Best,
Liviu
