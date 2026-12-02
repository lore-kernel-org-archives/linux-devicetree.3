Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214807;
	b=UUy7mzoDlL9Tv+MGZH9qqp0gdbvn/D7tuibFufZyfCboEEjfWLKDV6+jpNeCp/jaksqi
	 Le+1ic0Cl7AtJLyhpZE6r7uy+OCgO6OkO0TUojyte5hnRiNcpuAyszjuhfSfx5ha5EqEW
	 87cgp0ZHINew3m1lNxAMHbBbWCCHj6ZvL/LdzEDZn6ZFtEROqcJg8PAgcqCQzSNTKB+9X
	 Hctl4+FzCH2ESFbyt764MYqh2qcIfN7kFKZ/hC24jj98yJcAfJjWnZXTpW1PDBENwNrHk
	 EEhtPsTgbpDrhQVlz4uzRj1orsaGlZ1i5kX0VD7Wtg9zxAYbRksz9Puc8WaWK7uViRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
	b=qwFMhfLA36DYO0MLMCbc7/kRv5ved4Ild9mvQUKBxmy7WYgezZyRXGjpCD1FTrvtelx+
	 PC8+TqN7novcU2S3Cq0zlLQq6Y+vuYIIvigPSWy6M0mRZ817ULpRijoF42usy3RYxJwyK
	 rkUTlRW8k5wBErEfiQDJ6i2Hi8bNjttB3xnvbGNl21mdcI1wLpuPKwGDiPDC+nIrXZB9+
	 SFFDbnlPO5GiR2yeCwCQL9XFhFvuEA9/Gxv+Zs9X+hTA8zsCngjOqCx8xIqqpqVg/mt1l
	 ITe8D7xnXNEXnDt15f6mTZ+Xu3P6/poImxzXOZCpMp9xO86YUoJAID8dsP6FbfNbXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24pHAlk;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F33606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24pHAlk
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b59e19b33bso1679285c88.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214806; x=1796819606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
        b=w24pHAlk4uma0gqxWDW2AGk+GRYn4zIGiER929cv4lJv7BSOJYkFxUJlqsI1r3FmOn
         COECHJ8wqaO1/8EtRYTrtjvjSaLAU0fNV3qaxJ4USGXLgczzs0Y6EWQWUQeBh21n8YP3
         WIp9snIq4eKCVH3KlDeY9KAEx9F2QkSqeiZsYZ8eArXEUUxtPKVxzaRSHth2/RGMhW8K
         6+Krlat9gCOYktChNOYaNZ1XohnR1LCViNTJ1C3beja/molvinPRKrO9YdBJ/MY3UY0U
         PW7i4WZThaN1JuE3QWUGc+mFBP2k7+w5x5FdS9bGaZl+2qkTXqy1vNq12uR99THXPB6D
         pJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214806; x=1796819606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
        b=yisV1Qp2r06HgcxmDGlfCEavU6XI5v6LkOI2CsyekzN5U6Ms6HCGwYRfIkImVP8u1b
         om4B++LnZg3KSjbRVWugHH/9C6SiFaT5SooIhWJ8idIe77qc89AVbCLQkDvgZJdTlul1
         okv0TWG490rhzqf2RJ5IqmQ5Qf9+4CUdZRYESse1vYYvEoNUrboY9vZkFfWNIw8/nFOm
         ad8x8F6Ht422V55zMQBdpPqfbji40wHUDPf5p7P6tLs/hos39oi/IWgdz3n4mioL/aA3
         CeMTox2a54UUxaMvGB5a1Xg7Ngl+7UI/g1u7Ba6Au+Nm3LKDmylpu/o3gba3GEWjt5YE
         kqBA==
X-Forwarded-Encrypted: i=1; AL+hErGvrxFMGiXkOTvBCbbBzrb+m8IZbmxyRl443t6NsUsM+yPQVWHj05/Bh5Kffqn6iR/Ttcf0XY79O0Ig@vger.kernel.org
X-Gm-Message-State: APuU4Z89bibseADRWCizJzC9R3o/6OWIsWxHswc2ZntZYRB9zK1q9Yxy
	aJhIAT1hXTn0A/z1vSgMnT55hOopGvHBOGKakFIMqbP8j6jeJJ5TcGhU
X-Gm-Gg: AZFdTZfREvLxyIUgyOjcOqj7OhosfLbAEnB1J0KSC8qrCCRtbiaLkwLbmajin/MtD4f
	TnNHfH3ElUz09usao3FZxmMBP2Y06MTwmNAU4GIzhx9Fg1wuikktHQ5TSGhLuXVyoZ+VAsMTFhC
	Q6WEOmdhxubYpHFx8iLqQQ3IoKtbwbMTUGlrjh7YGzKuuAAddYigL5kVZPfG35NomNAOdfFMA2m
	B0xGYrqbY9dcCjJJgcOiKu0FxR0+kpfuenb5cPRO6F/7C9/gOfZN6fNGfh9Bu1OJoMaVV7n6wxs
	nC6RsjpO1JaVWmbHJY42TY75Yd75TMTsctzAzx5YKxBp5kelZ9J6GMZHo1dzJPFwECPe6KoG0lg
	NV2GKi+7VKe6A/O5GKFld2tqLzBjw+D+PsRq5CFiYhVin1Yev+DXSpkbuVcVSdmJGwLZyGkTQZO
	P5qlI/wRDONOiaKcoZ7kz3gzvImOQ9JvItrn9SBqOAvFfrTCn6X6OQJQf5+9gGk1p8knCq6bHcG
	hsfI+e98xm3H9f6U9QrLGjOnTk3isMaZNVtBFrA4Axli5yxVzzozaCJQGOzsfXUo6g58I/U8EQC
	zPdv3iKXVlGzvfEzPAs=
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id a92af1059eb24-1b5568a32damr38491486c88.20.1796214806108;
        Wed, 02 Dec 2026 04:33:26 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:8953])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm86868873c88.0.2026.12.02.04.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:33:25 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed,  2 Dec 2026 12:32:25 +0000
Message-ID: <20261202123225.45487-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

On Wed, Dec 2, 2026 at 11:34 AM Arthur Heymans <arthur@aheymans.xyz> wrote:
> it reads bits 6-7 of the message ID as an
> interface number where cw1200 puts a link ID,

As I wrote on v2, cw1200 only uses non-zero link IDs in AP mode. In
station mode these bits are 0, so this does not stop the vendor
firmware from working.

The vendor firmware is what existing XR819 boards ship. My series
"[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
from Nov 2 runs it in station mode. Now that the open firmware has its
own file names, could cw1200 also support the vendor firmware?

Thanks,
Pablo
