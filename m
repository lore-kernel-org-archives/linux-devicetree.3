Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746592;
	b=TNLFtVV6cKkdbm1PATNdRqRoqnDMeuoYpeedM/4QtjtpmvCBWEhzFvtGh4LZniqm/mL6
	 Nu7aLKOCe3TPUxuniTRRJSBJZouQtGATNVLE2W/wGiNu2hd1WeZ29Rg3BpFOD0QRAVIfG
	 6TMQi+MOD4rHE7TydBROr5qTmRN/19F3XFnV5KfIMkVPSPtnX3puHApfD+Wq3I6gC4uAn
	 1wjv/jy2daQYXYYPRudjno1AUFGRNagaOg3Y4rYtx50uNMXXwNjrzHXPszmI0cYEBg/zV
	 saO4fsnM2O8xx14ETCcdJKNq/txN9YFBtH/KaMhiG1b/cEBu1UgVuRpkKpO2wlV9MTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
	b=RLnZMkhZt3OIuM4uIXEVcjM7MeO/2UrpqBHZkoKLHmxtMRGiXOWbP8st+b5kInoK8PoM
	 7FJJXx+nK4iHwdC7Qsk5huQYtbADlNHtwjEnHOP8zX6v8zSeAfo2dHVpb7Vv5dJ3LADRN
	 bM+M8ZYQV0M70BAQwY+m7cUi8BxNSKidMC9LHZmCaiUQAKV3Dyw7Pz76+DVK3HXbk/aDl
	 5AZ2dVkjXuv5LEQVbwkCrVz2KLNUZl1LbJmcsKAZmIJ6ghm93ZzSWglYP0+gzZDHaIU8q
	 lrmjMFanvrxoO8JgL8wzOxc0DbSmZOLJmYDjj/x2JZhirxpptr0rLjC5rfGdrP5ipJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UxsYMrjn;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B99F606A680
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B99F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UxsYMrjn
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9213f004a14so66404316d6.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796746591; x=1797351391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
        b=UxsYMrjnInLXIs2ceedzjaJDBPRyxhl4N6ACivAj5gMsRNuxwal/k+5X0jdB0Xe3bQ
         6m5BUsKHK5KBbapZScUDfoya/FIcepQRMQIJvFsrLKEJN4jbRl5nmZujijxm4wA7cfC/
         gWhXncSDZz4vgBKMSpkdVQ4kzDl2i/6onGnQQ3f9R+AGqAtF4TB3Zsk28XmenXzsNllV
         YIaDTVgc5fPWJDH/KrjLN38sc/lBKrJJl/wHRHEowRxNeKmprcPxSkGPBVen4h2bFyhP
         Bh4mxL1ghzQqBIPiSpjuKviuiTWxySKyVASFFUpeqnzw8QzTfB361nq9YDYt4ix2M0yD
         gpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746591; x=1797351391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
        b=e3holH2/QjXivwsip8GQiMf7PlBd32p9ZEFhh5aiRNLxeGZsohr22ns/jdFN7pOu+u
         snPLzpCqvsRnKpPWsk9O1cOESHXIV2iskXZTB61/2TLH+vbEXztrdZ07cSEDJUrsnLe2
         6Ks9P8eLsUGHmC6wA5ne+lzIGvNudT8W1YljmZ/hC6VDGO6NU761kEGXJjnKmExT07Dc
         cA+HO2ZQX7x5SfwDC/orv3bL0V73b5DjMJ8YXahWL0Os6JwIFk0yY4ZaeS6rxVfBE+tf
         WD0umb0DvKp5wqbSOv4oX9iCBsE1Xoo8ZNeLDdFB+kaJiFN6rcKW11q8g10DgKeVqhYB
         VNhw==
X-Forwarded-Encrypted: i=1; AL+hErHvTQXcZp94m2eacLrdHOdflxwYYWPWXNuvciafzWefQuAlpypFSpv2IXkK8wu3N/YKw+X2fR4TbZS4@vger.kernel.org
X-Gm-Message-State: AB4q+uHbmgsj2912tIoFqeXEY5cA1314mD+Vt/3dzBGQviTdVVNmws0/
	VXQ8OQCkqAAdK/eRcIAyMPZOqS20/WBoZkSMGYbKDmv80yEKxHr38hgVV3We0zy7u+k=
X-Gm-Gg: AZFdTZcFchs+yPpT1H+WUX47/fLwslsGabac1C3JX1gqI6TR+5tN5ZC2TWcwlZ9FDyM
	Ebg3pB5uz2V8/Q1dtbs6Ef24GAuvg0yNHe7CtDPXTPthFAKSAVA9DgwevTAFyJz55JTTWSQmMvD
	OhigF48Rg/bxxAuq5cXXN8RDKJ3XvVBkr5VjDv7IEov47L/+6SWb60b8iIYxadICjHgGbX6PqTT
	FlWzf4c7Bs9RlwmW1VL5yVPZ2NnyfkLxLrVz+U42HZ1JBkA8dzvkziTse5qDMxZZcHiS8D9ECrK
	yl4S00uglhlWsP1xVk1COFPP5EPAFJmSd5VysSOBanUAX6wE0skO+FI2/Dq62jPhBh0xARRpmMY
	wFEpYS7sLmtPjbXwJ++rTP4Ja8T9IsmenLpB8Se3OXGBHuzIWSP9RpHYJI3uwTdONCC2/uoHaQJ
	o61kEtVQTEoO3Pb0E1FAaYNT3YSj8pMzMcYGNQNhKXbfUa73p2ELSz9tkNwo2/bttG4Npmaio5O
	g91Fa3pbbP9ZUNHQPaACb+5aiwp+xScD+R/xlOc4AjkPzFB+9s4qH9fR+ha7S73soq+qy6CBYdk
	ubGJxYXWwA==
X-Received: by 2002:a05:6214:2241:b0:921:d494:4a96 with SMTP id 6a1803df08f44-921e244e60bmr218701716d6.14.1796746591161;
        Tue, 08 Dec 2026 08:16:31 -0800 (PST)
Received: from behemoth ([2605:a601:9b7d:cc00::b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm118286016d6.32.2026.12.08.08.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:16:30 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Lloyd Hazlett <lloyd.hazlett@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block definition
Date: Tue,  8 Dec 2026 11:16:29 -0500
Message-ID: <20261208161629.14434-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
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

On Tue, 08 Dec 2026 18:23:52 +0800, Wenmeng Liu wrote:
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]

Re-tested on a Dell XPS 13 9345 on 7.4-rc5 with the board DT [1] and
csiphy4 switched to RPMHPD_MX: two consecutive 10-frame RAW10 captures
via CAMSS and a 30-frame capture at ~30 fps through libcamera's
software ISP succeeded with no CAMSS, CSIPHY, or rpmhpd errors, and the
sensor's 2.8 V supply and privacy LED returned to idle afterward. The
carried Tested-by still holds.

[1] https://lore.kernel.org/all/20261011204125.8357-1-lnicoara@thinkoid.org/

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
