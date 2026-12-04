Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388342;
	b=qxgdepfZWym4kGvtpr8Mng5WU5y93r+CcPJxRtSooPInzLVi6UdfD8Kttn/69fvyPvB6
	 s1jFoA2TRbSpYSKxYhdwl0pCzrMAgv2xZRSovFZlx5Ft97Bl7RgpBjSkc/XYPJn3pEX9z
	 aPtk6EIArVmuZFjn3zked770XM6Z//P76H8m36z8kAvXi7ZmF1R9xJjRyKoR/siDZ6OAV
	 M2rhqzAAc49BL5JPEZn2mt0xHPM1jD98AKcwDTmkZCCWXndPFKBRsxxd+1Chvcl/uXh0S
	 XYMquWE8S0Px8e9w468b3EFqqE8AVg3U3wqWy9DjhaYVyEtW07TuKL/AhDJqnh392UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
	b=mt2IiUVdHUNeRs5gcer7yG+SMBSYVw6MJpElTTdcGu9h8bEIDf04G4U+oXoUQ1pLS2HM
	 zjkImGFLL6K1mHnvspgwftEYc4D/gfmstm37ozUMwxda8zny1nlMXsuCE3+njOL65EzrI
	 //K1E5kENaUY9bxg02cFxmjxyzvYOoyUQwt813uo36iDeamb/HrxH2019Hglqhy0F04E3
	 hidVqguwhhIjoAx//PZHnTMUFiGSoB27tpv9qvZ4znMHoWi7nNQzt7qeZGBUlhHbTOfJw
	 ROQ6VOFq4a6X29Sx8WjLEVpXDlRHCXeqKFAmlNRLes4p01zdxzBBF2dwqzg7ZuiPOxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsFqwFLg;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53AA606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 12:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsFqwFLg
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so451651a91.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 04:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388341; x=1796993141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
        b=WsFqwFLgHIVZshJKsiZUGFAfixRvUWoRN9ZVt0nKsZUJlTxTvQojWdpNlPidE8YjQS
         v0HSPjL+dTWQU7kkLTauejrzDp6vjvte+uNeOC4CRNWZz3Ep8k6xcx/keMHeCSvytfTT
         r4PWU0/q4coUcCnvdeovBYd0aoW0SEtuVUMe5dQlgV4R5qfXjKV+AnczQLQD4wEqKwpK
         khc8IjVJlA6QVStPceqMA3/GTxMZfECXC8MgbE/bozPLuIyQyZOOOC8TYbO9orth/uAK
         +GxpF5Iu82niSN9/89mT6i7M/1jt0d6F5t3BbkFMBTg/J+19w1hJnUHSZIvRZTgswnb6
         tJmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388341; x=1796993141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
        b=UNOXUu3H/N20z8DLrVm6f31NzwuVdUUTjdNsKFw/z//MgKLdZGBBAlbDsobgvrP/lx
         1wkApkFmOClMTuG5wwt7cwqsXHY7UY2j5ESpSTAXlY+WkBKC0kuufj9myMVcU4VRlAcl
         2pxSXzdR3zHin3QvAMi5XWKNWCxVJE5XDMZXP6bZexR0tLc5A1d2X3DAAkeo5r6kWRw1
         riyqmokMVRZGktwskooflvXoDss1ar2OMrmt1x7X6Al89yNIFJxoTUx1wqVqa8mEzSzu
         Su+296a+HKI7Dbns3hGuyQ/qP/oYhpass+wnKoZ8NThPtpmOO0m8fcr7q/+FwAO71EYc
         s6sQ==
X-Forwarded-Encrypted: i=1; AL+hErFJss08OhLKHYzRDsK6KbF6VYmduSuOMvX27Aj4tcs42vRv0clU2kPzWq9dWvgF56IqC3nM5hzzC1Ci@vger.kernel.org
X-Gm-Message-State: AB4q+uFZIJ/21nmUHM2pkUzulCMwGbFM8F3EH98XC5EDg4ZTuAKlf1RO
	RxZcl6NK9SxS8Gyw26L1Db/NQVcuQ43aS6h4UikJK2LTE8CiBrQ8qhw2
X-Gm-Gg: AZFdTZdAnG04xkYUMfQnLbpAek/GFU/Agtal7LYzUyafCqGwcMKHEGPZ149LL4++EIA
	Zizj9VJ6C3/eUcL++ge2bMKwJXqEbBTPeNwWVhbCiPBfRBChBQSnOF20hKKv7g5iJcUpM0SpNRl
	No0+f63neD9ujdFLSZjSPdRYBp86uUGulSxdbRizk3gsN6ScJujvDd0wCz+lMSgFOEs3pq3u+tE
	5y4yZUDcqzXSiiZt4Be6TF7FklIqHg1PDoK9Be6+YeSbJuE8tEE7BW+S11+KUJaZG8yrzTe4mtM
	+rMojBkYH9VeluCtW7+mUBJNoitntx0LSeCdzv4Z8TFDtns5YlXH9WDskI1kzfRlRCOR5PI1AkP
	uRidJnXOB7CzuWqgJWxCHPK8/j0OOQtT10FGuXO6nEiYUFTycgQHkSJmBL1IT+eASnbh/lRLwZm
	a6kwtBd5rp7MNZTOVQury9Vyxqc8jeLSKb5SoicUmNlV7pCqXUkm/x8IbYC0JQuc5UUSk/8qtm6
	2yQQqAPMDIGPwGFrAN3iP8DDL+lfigGyhFFXVjLrHZqJGovc5ZyXf9dsQPd4m20MLPhHOTFCz6e
	qUco9FVGPgDg/LI6Od5tvR5V7IULw1FlveXO9d649PQ8c2TMrlyM/fyz2I9C+BP7nHBATn2ovZW
	+zA==
X-Received: by 2002:a17:90b:4a06:b0:3a4:77b8:1770 with SMTP id 98e67ed59e1d1-3b5e063ee0emr1757844a91.15.1796388340599;
        Fri, 04 Dec 2026 04:45:40 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd04e53sm1684971a91.2.2026.12.04.04.45.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:45:40 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 0/2] pinctrl: starfive: jh7100: validate pins/pinmux groups
Date: Fri,  4 Dec 2026 20:45:29 +0800
Message-ID: <20261204124531.80365-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The JH7100 binding documents each pin group as using exactly one of
"pins" or "pinmux". This series encodes that rule in the schema and
keeps a small driver-side validation helper so unvalidated DTs do not get
silently accepted.

OpenAI Codex helped draft this revision, and I reviewed the result.

Tested with:
- scripts/checkpatch.pl --strict --ignore UNKNOWN_COMMIT_ID --git HEAD~2..HEAD
- gmake DT_SCHEMA_FILES=starfive,jh7100-pinctrl.yaml dt_binding_check

Changes in v2:
- Add schema validation requiring exactly one of "pins" or "pinmux".
- Factor the driver property presence/count checks into a static helper.

Zhiqi Zhang (2):
  dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
  pinctrl: starfive: jh7100: Reject malformed pin properties

 .../pinctrl/starfive,jh7100-pinctrl.yaml      |  6 ++
 .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
 2 files changed, 49 insertions(+), 18 deletions(-)

-- 
2.54.0 (Apple Git-157)

