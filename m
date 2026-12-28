Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478863;
	b=KGnzTaMgAOYvVjoA54QrXFVyLMvcQHXk9mt6YgUrIzq6WzpxYs4J69rLq5JJK39TJ85l
	 dccuNA6vydrR88abME7NIjJNf+Ey3GyAjdobIiFGs99Dqd2aInOicZerqkV+Awp0ntNlf
	 fXAK8pj/JF/HotoeV7bzTRuoF/x9VfAUzdGTP79xU2ZmU+0UUMDReTO5UQJnkZfEqIXVg
	 /WHIFnRXUAQOYwMxCxXgIWlTcRaxoDfEocAODX9XvExOwfHttCO2qeWaww3ii7UpLjAb7
	 T1V9X6+GKQMamyDveyeJJADNAHqYjCx06FL9m8UI6fYCOArLOKvyjWcqMZgQLs2G0QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
	b=wQuhXoJiMFFgC1mKjfR2T4v6jRmf6EAvhbKE73W/MBV36xeQvPNBktXghq+cyaYQ88hk
	 SJoT6+ZMYUXCjyEJhuwbIeFHzJzq2TRkKh/LyabWaF2B/UopY7jD6S4nMjI2p5ILKxAPK
	 GYSCp18LoUDWpt3peEmF57D/dIw2LxNpD8ZzaF4vm3A8k+RjZiqRItNNNpJB0fthsg+VJ
	 6mUhgJG6Z4UEzTSELp1wVHxwWHi50DSKF9u8O8/4RT3WEqxnamCkKOCd9gFUjHPU8weqA
	 Ot+y4r5syEYbxZt3GWNY9Cj55gSQ4yMPIp85x/Hh1oCbUoiVr1MnvxzonII0McNXp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUyPorm;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37E0606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUyPorm
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16819c856so976552f8f.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478861; x=1799083661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
        b=DOUyPormnkKWt9qWXzltfXY6sBgvX6q+AINFaejKROlcVOe7JtzvQjDixTVkWMNuT8
         D1XPJIT+wqZRsbZN9+67Us9s7/SrL2mAj3zSaXq/HjWn2iSW+3HrDidw1KGtMnBf3Lfv
         moi783XAy/xLWxbYw1+dbCpK5PCuE/htA4TDWR+K0Po/4e7RuudwOvsrSuvD5IMk80hd
         BmQDsEN4WQR17kzRFFy2M4drhceC5qTCj1hhfJBFZw887Zzo076wEI8dtuWVpfaGXr5e
         5N/zS2AQhR3nAjrJRzOuwM/91mUWpRpzU0p1pK0+bJN4fBD7cUKyQNlUolspb0kfHgeb
         IdWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478861; x=1799083661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
        b=I+mjJ5284xxjhgQt4FKEDf5atVHZa3r3kvMuRvUmC6GSAOXnekqMufNIXY/L9ZCGcf
         8cUTxXzDb0hZj5yw3PZtsBe9upzxIrmDdF7tcYLtQIIAi4nJkyzjwH56FekPryOKBGjH
         jQKxpQ90mOiPs4Ck4kIU8+CNHNKBMfUr5CCvawQr3sy5viHOcGPnuiOFbClpbiB9F49k
         M2WW4T1ofDDUjTwxmRrj1t1jUwW96m1CXV1IY7cUBV99ygg+QsJUJjpoT+j8HXO9SGRP
         ahRqK5ED75VjFV/T4lBDhLNH+0MAxWzELyUaNQf8w9gfiz6cJ7/BrvEAlZ+208JxdEMJ
         xJFQ==
X-Forwarded-Encrypted: i=1; AL+hErG9Yr0jP5wFthvPaywPgc++ofyrx7NfNyL+i+SrlxeQvFUt14PDQbeDPR2Fz5UsGRNcoChzihKgqWkq@vger.kernel.org
X-Gm-Message-State: AB4q+uGgLAiUxyTvPgQBCIfsy4QVBdY8JB2/NFEi0m3Pwep4XyTWHRzC
	+YJrGz6mN7g9+VgIs3lui/2eHAK46J6eScyom31dyDVUkcsRvejOm3l1
X-Gm-Gg: AZFdTZf7EMwZ7WxzskaQHPCMy6CgyzBVTg+bi6eCdsuNmZ6NDiWQ4XQcSeKTaNAdZxd
	nBaHa2YGBoXEYAS7cbxcdFTkbSxg8ZqpMJSFcnmZg5SeCT+7jo8MK35SmypJlI4qTmmoYviTmrB
	jPuXjF/L7Ch1obvHFdh0DvzpNusA1NAFdynlGCD1w4Vlcrs46PTu3bX5DDIYJVbkjXuWRhsaMs4
	dTd9x/JPM6xLW1+uYt49AdJIYQgca72hiaCeFIRpnOQ0hlUnEpKDao6awXtW7RBsfUl90JB6mm9
	rA3Z/GJhZJiab9+ahMOm4rJpkuzbjawxj8Dz/nBEhHa+AFvcJiLNvekDHKuq/9lkst0G9UMoQ47
	mbqW8p31rmp6GFIzhTT5PmTVCdlzctzPfw6W12L5LEkuOl1MlwuCEvnGfWjwP0aYlxenj2Y1ou8
	xLAAijvMc2SRGIFExBYPQM460RMFz5AYwNHfpo9iYCOkhjhxeSQP1TJZ/6vpFoA/C5acJKbKB6m
	gEa7YE+efydIaT72yFExtB/1Y0R1+FBc7uAYGHXBuegNbJmb2a3wL6uFrRk16yKnS+gzVmYSGOs
	s5g2hUZhZ+8vWiq5zMjl6HQYk4tLDaVjxF/8K+lOjgLCkCnsa46fVFupn1dd6zbHZ/qG/rB8Qi4
	7KCJ0B/FE84P+z3u6cOqjRUCC/gRl3TCPfGjgiyOl9Am3fcS5YZSmPlMBzmUdjWX00UAtiXZyhZ
	+QhDevq1FRSlErh3ePlsvXgxR4
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eff7a218d2mr33838618f8f.9.1798478860669;
        Mon, 28 Dec 2026 09:27:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm39496686f8f.51.2026.12.28.09.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:27:40 -0800 (PST)
From: luka177 <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Mon, 28 Dec 2026 18:27:35 +0100
Message-ID: <20261228172735.55206-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207194548.065fdfaf@kemnade.info>
References: <20261205131601.37d78f97@kemnade.info> <20261207194548.065fdfaf@kemnade.info>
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

On Mon, 7 Dec 2026 19:45:48 +0100, Andreas Kemnade wrote:
> So the initial state problem is already part of the existing driver.
> I have sent a fix.
> PM extensions can wait for later.
>
> So this all is a
> Tested-by: Andreas Kemnade <andreas@kemnade.info>

Thanks a lot for testing on the Kobo, and for the fix.

Your fix is based on top of this series, so unless you or Lee prefer
otherwise I will carry it in v3, with your
authorship ofc. Then I can also read back the enable state at probe
in the same place, which sashiko pointed out is needed once HWEN is no
longer toggled low during probe.

Agreed on turning HWEN and the supply off while the backlight is off;
I will leave that for a follow-up once this is in.


Thanks,
Luka
