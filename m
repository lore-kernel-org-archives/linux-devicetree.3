Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810866;
	b=HZhyqza5DenhLHjlWgA0bl3kXfXrLkxWD0mhybU1F7Prh3Jli7h9MjMWqR/DpQ1m/tDu
	 mvQT/aBE657UrdXi21eL3sQjMDXOd0CBYGFHGDjy9ZFyqjlbziLEudVOLJCOrBGCDkVY4
	 xP1c3hInKqcRFFEorWnNYEB5dlH7B27mNmLUvLBMlL0mbOZBjzEJTjwva4KtAzy5BRy8U
	 jKU5f6288A34OfrNqifumj0whjdwmRU0ofy0L3/ErDqe1b99bqLXy9Aw6uQIJY572ugPe
	 +uf0hvdy8jx57oKWtCOIWuFGPhjEoQvuYjqkCNDmToJ8jg5o686v2ejiVt4htYnIuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JLZKUzioy9bT11spCc+5NzpNt8bQzltNHrxgRw66Tbs=;
	b=xkiGWTRhRp15qlGEJMinQc+0xsfeWGCZeGQnkaQBnikMYnouGZi1KC/LnteDrjVtu0ZC
	 E8QKr10nxIRgnyX7R5hly2cu2/Q0hCbg2F+hN/HSaIcTzQABE2TBwAAAOzeli2rpOnRn4
	 UIVTSm7YlqWVwq6x89pwrdVzmfDSUJK2OrUjPJuDj4h3fKCv2kxDDGzWVK0jhvVKbgjoQ
	 550fG0L0YnsvTotctGSCpGs9bOqvhtsFPEAdWK70z4YMm854dqibsQlLjvpH5XQexA0d+
	 UPg0XDwUE3jDVdkZFW+V/qZeEu5B8RC0o54RliJy9MdZeMV4wlRjvctx3ucnz5RU0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wECFAeS3;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBA8606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 13:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EBA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wECFAeS3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11691371c88.1
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 05:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810866; x=1799415666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JLZKUzioy9bT11spCc+5NzpNt8bQzltNHrxgRw66Tbs=;
        b=wECFAeS3AW8rboAc55+zC9bw80h0Tc3SrEeoz/rMRbfA4mlEtdilkdIVDgcz/IEKIW
         3fT0BLTvgeyZW/PLcCqBp405qfi7UX9QJozCE31goWcz/rP4efCn9IG5WsGLWPyXjU+T
         fgWRl6ltnTkN4Ns4QPIrLtOzka8jgMnvQeaXhpFbK6w3eOqoRxCkLMFpVo8YpJ+4Moug
         zl4eCZrabCZWJ22j7sLEdxLyQfVeTYmHNaYDyChKMnrVL/WTIy9v1RJaD/HQqiC7hWIf
         1yahfCh3Nm0OAXfsMYIsY6SgLLj+Oz/4m1LNWLB9UkqD0Rqymo/RO1jWn//dbwEfhnCI
         0dAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810866; x=1799415666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLZKUzioy9bT11spCc+5NzpNt8bQzltNHrxgRw66Tbs=;
        b=NZXsmekBSE1oxlgN9vs4CZz6Pwp0obj/PDivVew3CxNuVUgwZu3OcUGJM+gZzhRqB4
         25ovjBUhrrBNLEZMmkwhuD2Xgn6jA9+3qRiHqx3iHhBkL0EgDWqu5Zfp2TA4zIugeD08
         sA52dGDwXEjS6CRUBVbTwS62EBRK63ij3BjLnN4vPx/8wDq0cixEq4wRM5eOoqGxZ/0o
         2CcyPXxezVFJp689kXMksuWBy/pBlJBrRA37S2x07rIvo7Xaa9JzL9CAAQYSKUpHT635
         /FcLvSC6avBj3glAu/rQw5Ow3wFmWvSD+0wmhQCMWskvyKGV0aCaB+Ol0Lwewy6k383X
         0Azw==
X-Forwarded-Encrypted: i=1; AL+hErFUU+4PUIO83pOHpdB+04YOnqoUXpUWHlow6g7gtd5Cz/zCH8wUwtalzaQTh4i/bZaRd0xxUXRCO7QB@vger.kernel.org
X-Gm-Message-State: AB4q+uEG1Kyr6WVnNixofZCVQI62kdnhOoqr98PQQ3ECVOX3t+pl2Ry3
	LfzT04dYQrh1k2uAavfMuITY52PY59FMhDgXQXpawRRl1fUKwDDbM8RA
X-Gm-Gg: AZFdTZduyyuc+THdRtKHY3dCmoxBiMlVHMpwuYYCFqINyTstvlj68gxjJf0zg54RLVr
	mcMPUvw7vRp9NjY3IfTeUcOI/pPEJRIK95voUOkgT6GthDYmtznu4aXKOx1sLh1fMlcVM8WngN6
	R6CwrbWTK+SSztnDVeHOFyNr8+bwy+WBeRzBuvEqxDe0FQPRlWMIt7f6XNlOZJK6R5lay7x02Gm
	oMS6WTJ2CGqEKHSl9j1VIFOBlfBrlcN1161LhNl6b7RAdZhlj+d3SJPvLDUFo4XGepq4CnBBqj/
	DEMTA3nCUuWDf8o5uo4XQPjgwakCIp1loKdpfpU3QkKK1qS+rnf/nfIAWjOZoPQ4GGLpFokY+Z0
	C+DFazsxwfFRDv8of9QxhPMvdOiSrXIOP1ofrrnwKKJwvjgvssMp8QtNB89jvA+IHuFIglqlhlw
	W8XgeiubCsvbStW6v7njq+5EW/AgRB6tIZwYi7SjHX8j1l83vna0unxn57KjyyORkbU1tA0YsE0
	N5F+vPyipjl0LiJrVMMk2TSgJ7Vj65WiR/R9KM8FqjwI4p6D5M+KCTnTHLGBFG8H++4p8AqWnBF
	+sQmyFSTPQhy2zMmbq2vfjdjecaMTYhFqGX/qBAqJLYnQOYskiSbJ3bSbppvy0fyaQ3OxGz+kSs
	XMTZVg5Qdxd0jH3n7bzU5GCfIeHYYlLMKAEM7WyFF1uYYNGWd6TJEQReD1CHkvZI=
X-Received: by 2002:a05:701a:815f:20b0:147:a685:9125 with SMTP id a92af1059eb24-1c9b40ebf38mr27840822c88.2.1798810865521;
        Fri, 01 Jan 2027 05:41:05 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:05 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH 0/5] ASoC: max98927: add MAX98937 support
Date: Fri,  1 Jan 2027 10:40:43 -0300
Message-ID: <20270101134048.59477-1-mest2011mest@gmail.com>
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

The MAX98937 is the speaker amplifier of the Xiaomi Redmi Note 7. It has
the register contents of the MAX98927, but many of them are at different
addresses. This series adds it to the max98927 driver through a
translated regmap, so it doesn't need a separate driver.

Patch 1 adds the compatible to the binding.
Patch 2 adds a chip type to the match tables, with no functional change.
Patch 3 adds the MAX98937 register layout.
Patch 4 keeps the "DRE Switch" control off the MAX98937, which has no
DRE control register.
Patch 5 holds the reset line for 1 ms, as Xiaomi's driver does.

The series was first reviewed for the sdm660-mainline tree:
https://github.com/sdm660-mainline/linux/pull/262

The device tree change for the phone is only in that tree for now. The
mainline device tree of the Redmi Note 7 has no sound card yet.

Testing:

- On a Redmi Note 7 with the sdm660-mainline 7.2.3 kernel, I loaded the
  max98927 module built from this series before the rebase. The driver
  binds and reads revision 0x43, the speaker plays, the volume controls
  work, and "DRE Switch" is not listed.
- Alexey Minnekhanov tested the same patches on an sdm660-mainline
  branch based on 7.4.
- On this base I only built it: max98927.o has no warnings with LLVM=1
  W=1 after each of patches 2 to 5, and dt_binding_check passes.
- I don't have a MAX98927, so that chip is untested. It should only see
  the longer reset pulse and "DRE Switch" listed after the other
  controls.

Current and voltage feedback for speaker protection is not wired up on
the phone.

Tool use: this series was written with the help of AI assistants.

- Patches 1 and 3: Franco's original commits declared Claude Fable 5.2
  in an Assisted-by tag.
- Patches 2, 4 and 5, my changes to patches 1 and 3, the changelogs and
  this cover letter: Claude Opus 5.5 and 5.6, through Claude Code. I
  asked it to port the patches to this driver, address the review
  comments in the pull request above, build and run the tests on my
  phone, and rebase the series.

I reviewed the patches and take responsibility for the series.

Franco Ortiz (2):
  ASoC: dt-bindings: maxim,max98925: add MAX98937
  ASoC: max98927: add the MAX98937 register layout

Miguel Sobral Teixeira (3):
  ASoC: max98927: add the chip type to the match data
  ASoC: max98927: add the DRE switch on the MAX98927 only
  ASoC: max98927: hold the reset line for 1 ms

 .../bindings/sound/maxim,max98925.yaml        |   4 +-
 sound/soc/codecs/max98927.c                   | 136 ++++++++++++++++--
 sound/soc/codecs/max98927.h                   |   7 +
 3 files changed, 138 insertions(+), 9 deletions(-)


base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
-- 
2.43.0

