Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315120;
	b=RcFSqY/ZwPhNEjRvpM37xkBFEtZR0MLyDkYuGaS8QYWpNCzAdBvFkIVtH1ZpZmAhp6YP
	 Rp4bLulW0dLxjGyX0de/d96FjrFkPuu/m/DmkQ1uXpbTkn7jZMIBHeOWMv98IriTq6Mqz
	 JuSF/TJVkybmVEU83dq/pYgGd2IprK5zE/VIVLBw/EkssGEi39A5FwEOJ5XViy3n4pG4g
	 svHAPEV7hQ0zUHeL7PZavdq6ibT96oPyIT2pzbWLP0KICeljJDdYtJXOMNJEw0tZAzZhc
	 dehoeioL1j1noJ4I/dci2mzNMlls7R2aymGUPJyHQlqI0pzUSRJz1KH55ltNrEUnxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
	b=AvRCvZ/kSTialyc87obf7Ymwxyh6c6fqVc/VGixEX+cTp+/4dBSDLy3+4qKesc+99b7Y
	 l2xIvpJN43umzIohvbtMMvkNia6f9Wzoh2nrSbCcGnmWDCw4iRb4dGW4lHvILd3K5EypR
	 nnXioxOlvP1uIh9tSCey4gssEbbC8oLLqW2g4MKf6j1Rjbg5TwE7gKpTVvHQJHpXvppao
	 Nb6n0EsMvi3syxEA97JSQstwMotj2xskmXrDFNVa80yPLyKUk2q+ChEl/cO6MQIyupRKt
	 5Jux7lpeQjqYt/xsA2t0s8gIq+YudbDKMbLL9zhNY9Q2Wyh3Mp9k/Z2OoCnTWS1SkfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtczeHNW;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8AD606A334
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8AD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtczeHNW
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so115172495e9.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315118; x=1796919918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
        b=QtczeHNWTKrmQUob5DHL2QsAfet22orA6Lwp+8Sx+1T/NqnhLZruA9wrSfEtHhiTl9
         SVLF7DA04o5stIdENBlFoTR+puNBZx6l2yeCTqvLkIBFF/+f0JR+DN32Py3hbUs8yg7T
         /5g27OkOPBEFtfDcoY9OWg/GOZKrIhqit6gNHDRaYdD1B4mhWVF/D8TxdzXldLy6rV3d
         V2itsR0Uy60gJX82u84JaiSNDRtsP04ymTIZ+W7XDbN8Sgv5qddWy6vp6oW6AOGfiNus
         jK5gUAJF7C5L/nOnFbtrQTFNPe8begq0KjI7GF0N05kd+LaqMFtjOg7w03Nbh67KsNuf
         N+7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315118; x=1796919918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
        b=z1A4DEbZuXd5TN5fLNuwWDnr5IqF5qO6zQHs0MSU+LsUplHg3UIXkzUIlY2JjA8eIL
         +kOvWYkKaSfvO0Hhf7kjy8h7PF/di2HhEh5GEsEr4dD79Q2ae5n8a76qe/Fr88/qomMa
         qOI+jJND1r3TuUXT0AexTnpHaNM7JwTjWKJg1qpHlKCdxygfmm0ZCEBGbOslNXtEE5LW
         c5xzQgK9LKClU2ewq/0Q7vl0wdnY9f6wKv8xXARlagP0A5BahTLCQGf7hFNr8Xocb8eK
         ql1bvXfP+Jd5ndJQiTJWOHJzXrNQFWUx9AUs14CfqUsOLByoWL2zs49opk9H6GWQRPy6
         kqmQ==
X-Forwarded-Encrypted: i=1; AL+hErHe5LLWU6Blu0SvBwRuxqLtrIb8Ctt74bnrjviRybgg3QjMYd61bbQwntw5QxTTe8oxUgKzY034XwcL@vger.kernel.org
X-Gm-Message-State: APuU4Z8VDxTV0NGklhevVltyJQoJcynbSbBLGyWzqHMt/X8gWfNwLoXw
	CKeRyOYj7WiYLni3OdAbK/amE4/j2JCwHAoY9c3Bj9NiefPNSqtBcRGP
X-Gm-Gg: AZFdTZds/4SkZGbOsGjgWLozEHkz4LzhDT+WfYelaBul2CCoGDzdvE/CtMQZGLZDiXr
	mHFebQs2KNkq5VXDCIC9z5qW/HHUuoHtAMzLt/oMa/KpOKhzE95szCYobdaR4a36kEBRA6gUf8i
	ltzym0TlNyIZP8hQejRSzu05WSvg1Mf1WJ1k4cm1mNnXfr3Z+Nuz0b+gFatjyTiJGPV/v+XxGMS
	2DQlngTE6izg4zlnIZjT3SPJfQTGSC6tDsz4KXmNx080WXiqr78SY5ITQWL8/kEBvcOaRcnLmIn
	NsWwLFjQ/HK6ZRikNMiZo7xafZdFfK5L5jQ8iNnBCYqtp9xJg6JJtx9vbtx5Bp0eeeXNeUsxzTO
	lLKJ77AaXx7ROPUO4Pq6DNe07MYvZzsok1WO1JQju3RUDNGoBXwQUkqhXDOzkCUGpOPx8Trruq0
	pWLSiOHfCos+Y9XJF/9sqjSr0cnHrIfHfJFQdLAk4356XHiJqC195qiu3hfs9DjiAaHL0F8e7g1
	UntSj1fyn1WDuj6d0sj0pF3ectvqTVkeSASzqi5OFSyclEFhRiPnrXfehVHQA67V27shc6xKM0a
	TzfdORaemfMGH9e+62vD
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id 5b1f17b1804b1-4bb8880ad68mr869836965e9.5.1796315117969;
        Thu, 03 Dec 2026 08:25:17 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm88666695e9.5.2026.12.03.08.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Date: Thu,  3 Dec 2026 17:25:15 +0100
Message-ID: <20261203162515.2867030-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-247808@kernel.org>
References: 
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

> Should compatible and reg come before #sound-dai-cells in this example
> node?

Yes, v2 lists compatible and reg first.

Mehmet
