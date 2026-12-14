Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214224;
	b=Np7SgOkf1s87YM9zw9CgNy/XSJW3EMnbd5jAHd8PIi1N0rlwuuO9cjv/raXCEVNoWUYR
	 9xEsTT1oOdbe1V48pYkRFRiDwilZRp5of40iyf+u/xNITiRnG98ZJjAUyMQ9MipL3UmTj
	 3JY3y+mTvOGlUip0HgaJ9H2gpj2SNoxAx1Kek8EHWi1uMRDcjXiG2AXN19GPIsySpeMCt
	 l0sq77KbkewoQFKiYuGJdFi4OJ1amrvujD62Ogn6oKD9xmF/DLMh0p3orQXgTynsJo6dU
	 wbswkEeRDYnd2tGNtPCSPMi1N7xbpi9kbKoemT4Xeyw470l0yqhH2jYSM9DsxPO/mgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
	b=VMVUAd2UOBD+ER3qHK8cfBHmH2GTUq6EL+ageLhicspDDFCTK2D+F26qFmoLiz9asLjR
	 /8wWyw5gcGqCsAc9LPb5VQmeUPNcKQTHYBuvoeeSm6dJlxzZe+B4u20jwycrr4vVaLe94
	 KPthqsQCp3MowCEyOpMMChbYkI+vX3t/hw0JC6OZtpr0iqCnfFJeethW9Metj0zbb9nCl
	 mmSghQ2LPmiV2LBWGYJRbe6adooalNRSAewcCZ5Ca/MFUMs+oIxEs1Ug0QdNlsXpKrpl7
	 3mqj9AQUnzq48p+o2/Z2ixKMk+HA0qwUVXFsLWYYQ1ASmmtxaRY4FfUdWKCXB6waMHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BvwHY/mz";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EDC606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EDC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvwHY/mz
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b98b2e47so1258332a34.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214223; x=1797819023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
        b=BvwHY/mzyRVIJuJsOdNZpHucvtuCGA/IaePXBbsna0hQETRVahkzK2WcwGXEm+GD0J
         N/JUFdVdirArRYuwYgoXSDEy74DvCC02XuRBmP2gndUvr9HJIDAAim2OK6HIt7655PrS
         3EUkePQuZ1Xp+nbFZgaET8MpwNo/YTHxQURw54lTj6lrbut82Evvq0cyDofIlgn/OWEm
         pOaEmfZZZ5kyGq5ePFmcjwIPZZhyt7qvtpkSTPkoInba9hcVLWSEa5IB0H0v+JKo2haC
         cf5xxo6NcSDenSdgVJx3nVXh8XJz4jQVloz7EyipbuDgEzvlTPL8PRoAfJL1y9k5D0Z9
         ktGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214223; x=1797819023;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
        b=NDoUaOO3MXkPVyxnYAppbChotxX0yYdfuGCaSEsIfocpDDfpx6fxaom4b7xyqM6Wo8
         hlfc8DMNKAwQmIkTjn2EzIlsb1WkW39BXu8pgJ60CFWubqyZoGl0qYLHha1f1bdeSoIR
         QCNNIObUVKfylL9TsOXkrc7Ej+mNvazK/C5UCHODYGmAyvLcHphC1lRTW0N+RtaMT0AP
         0ZouaR7/BK5T0wwts/qCYLMi9fCSMKsYZCin3EOAI44DphqkJmUJ73YzELXWc9ky7Aom
         3T2D9YPhpxXebsoZ1SbvRiz6aBojUJHW3gVixeby4WGwUdkpU+FaS0m0TJf0GsPWkhlo
         LYCg==
X-Forwarded-Encrypted: i=1; AL+hErG6XpzkyjtZsptFEYHDUtvFl1Q68r6U1LSNXYbaP4y358zRYVgOPt6dq+gFknvMRTm28EDHesYnouFk@vger.kernel.org
X-Gm-Message-State: APuU4Z/d9Y/+E/Okbzl9O+QQOOS2F2ASNGAn8j5Np6HBPXfZPWi2/4H2
	fvJtwTKU5nBr0RW12LiXPpNFDva+Vv9AGAKambh9FXhnhT7hF94Nb6US
X-Gm-Gg: AZFdTZeTECQIr3Ub8emsWRCjFsdN0quisY3OIHEay82x+9NwlCH4ug0zlFHgL0T13bG
	3YvoGE+y9FzWt+I0J/z4GV889JU/E1DCQQOTRu3+Uvf7tEhSSl41RHvTb0yKFkMYnctqDmcf5aI
	uwXNUkJSUuzGY6FT1SO4AUKKk8NlyMleokFVOzxRs33UP8vLwhIkq/KxrUDf0t5ZZHMTCupn01C
	jSEhcyg2+x4BPk6ZIP0UeeN2SI5ILgLTmrLOWCZNz4RVHevBZFLyO2gqX15NMm75vD5/9E1W5Cj
	M0yssmJLy1igi16/p7i8DlEcc0lviAwrCMqSmGnXh+r+LCmJ6bL2v2D9dhsT22FF2hN68RfhESH
	O9YnWH3pfwGKsuC/zOPAxEHFo20BmlkA7ZC8a0QcWl3fpRXL1KDXOBNq3uip1Ln7hcFKoMHJykg
	IMEPNXHCEmSgBNXL7NolPmgu9wXd/lljT7NkIY4n1GD72nh6sKXGpNsfHJ+u6xwac8feX38pOxB
	pIIKK6ulEx6gYW7LRGhtrZryMmfJ8x7s8XzKTWUIZCNNCNmHMUI1d2eUSeuLSL6Glb/xbD9o8ed
	7Ntn+6W3XsxN+OpvItjCxoaH6pag08v02mlKsm3Ex9Y5GgT/ceJNCEM1SDyoRNSusNVcin9rWra
	XMDVJzLVOHnHYo+pmAfvnI7lMQpKaAA==
X-Received: by 2002:a05:6820:2903:b0:71c:58fc:2a83 with SMTP id 006d021491bc7-71c5fbc2110mr5669252eaf.17.1797214223079;
        Sun, 13 Dec 2026 18:10:23 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4304905a34.11.2026.12.13.18.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:22 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Ben Levinsky <ben.levinsky@amd.com>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	michal.simek@amd.com,
	tanmay.shah@amd.com,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/4] Add AMD PL Mailbox and RPMsg support for the AMD BRAM remoteproc
Date: Sun, 13 Dec 2026 21:10:19 -0500
Message-ID: <20261214021019.2367551-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203175731.661503-1-ben.levinsky@amd.com>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/4] dt-bindings: mailbox: Add AMD PL Mailbox IP
      commit: 7e476485a652
[2/4] mailbox: Add AMD PL Mailbox soft IP controller
      commit: 002eaebc5cbd

Best regards,
Jassi
