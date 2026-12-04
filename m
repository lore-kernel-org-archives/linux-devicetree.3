Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398708;
	b=XV9m0CEHFBr6/UtQw60qJ33ff17nFJXcFMM9T6lX0EykYLPcHpPlXv7JyvGxc8mdTteP
	 Sf2Q+EM5HdIuYsRmmzy+RDYLsxD5L07rng218jROLkqRoYhMepEAC1hoFY6hDwlXzYtSN
	 zR1QxhrEuWA/wzh9RZ6TYi8W8ZL4swTZxt5JC12WSAL01ddizzkaP86qQvnH+4eAQkPlH
	 iil5i3cQhU+qO6AXg+9Yr3cVkQovjXgh6p6HScQp9chMz7vgwW1TyXbV+Dv5LiiUT0mxS
	 SoQDBzigcxyRf8qmwnCcOeKWPU8aQCLQv0GkyMrr0avaaekHt+DdJdfJ2AbJUPgA6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
	b=flGTd2NPHQnnrlrchM++cQGc7Cjs19URyHITivAaP3lbanBUfgtQF1vezBGQ/P/3r9xr
	 QO8ITn/h7FDFYF2deKx+z/eP+tll6x2oySt9QU6V3YHjJ7beFIcZGPPGYY3rGNc0c4zBY
	 6HLlZIEti2PlqI5lVoTLnDywSdVbBw28/aTTiaDMOKEWuDTrxqRF8KSqkTcU1NRxbEbOK
	 Zh9PowJxVYt0SIAZPKFPhdi3eCmbNg1FXOwKi95I93WAYqVxe61hRVDKzANK1HDfiwq8A
	 YjPhHJML8N37/DKG6mJ+YcKKs2RJ0ogVCZLscCNwo/71OM6E1SZa9cpJFY2OHaeK7CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="PQ/MQ85/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3426D606A338
	for <Devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3426D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PQ/MQ85/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so2259991eec.0
        for <Devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796398707; x=1797003507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
        b=PQ/MQ85/iV470UwVH896iWrmReWPd57dgJ47QXEju9tPs7N7HoKOeAzo2aeHMcbh7u
         ABQpGc/jKoNetESIYb0zjwJISgr0gWLjwBxhtVk2ucvMGMyJ2DPILC3VO1v+TaEANqBp
         RnK55yyuT5BAhqBPxOuePLuwK1HN0XOXH1+8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398707; x=1797003507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
        b=b0J0PpOWCt3xmv+lyjlHpEtQqmggClS5puTzw5LYNCDrO0dJUzTTmyzFflfSVv5Kaw
         89Fr+FgZBVPlfQqx5jXXHMHBzXVcntHsBZG3ytBHsbc8L2LRxR1OcW8pSMhF1MJ87RNB
         fVeJOl4fbWixTjNI0xubw/rG0MW5PbxPtgWPhujbl4Id88eCSvcXlFAH79xSWJc1GLjC
         czFnPoXYNUTFQ93PjxPRMHm1tB1CJu0PIYZFDHvL/azJQK++llz+kLIlkSjd2E0Ib6cV
         f1PvEZ+rOFI8i76jq3t4hh9m1K0UxrG8ld9G3YCbL4EBS8QpS9MNse8s1XCD+D2KXQLR
         3mJQ==
X-Forwarded-Encrypted: i=1; AL+hErHdXKIacBMviE48fLVUGt+ppsbWgtZTlCkynWxWBm/OEGdvrSDLeEzm+isxql4gPeD4aZ6fqas3kCXb@vger.kernel.org
X-Gm-Message-State: APuU4Z+B26jbgQ42oELaJy7exYdOMn2+CUB0/RXhwCZ20nfm5jq9Wamf
	yuyasmGAewSI0PIZU6J96KRmCLDL4CcjMzxKMog0eKOjx6CqAhRR+QLiOZjI4hyy3Q==
X-Gm-Gg: AZFdTZdgt0MMqLuNK1PcKCIcZCP4ykI0Bpgtp4CDRXuQ1q9ruZ1DnmKWrEpdReYS6nH
	aQxU4ozJE/OUOIVEKuMB54ljq0jrEKywTT3+CjqbHEmJPN8BfaRmMTSRRAlDxjh0ntiWt3W3P2g
	wqWl+CNJ/uU9+isi0kf4dB0sJ0E3pu59ZCWzCzv94HxV3v8ZWuTQ4PyV1a5VKCZAJbSe9Js6sY3
	trJIqvsk+Nz/yYEq7X+kfFXuRr2ORIetL8Z8y4mpSgE4UQtrwIujVyPk9idu12x8OROAV6p7lIN
	SN1eIneXW817z9gbMithFKBuJDNALP5UC0BlG9uaH8+DQDmrAQztHe7TNCP3qydJP3S1JbygkoY
	ttuk47c/5Qm4TWVffumrsbZ4YLAx3jolQfywDEyru0wAsmXPGxB60MJW4YPQAz+q+3ochZUF1u5
	hEhtk+ROPBIliWaEYJigkIDNQqywnaPEo384tPsskxamPWsKDPu2Vtn/Jd6PYQQxplX5nftH4QA
	UYj0YHzte2r46y7QglDBpTymM2D3xKmdod8n/yUdWWxxK9HmuKB/DXmIUJ0uTaC+cuSHLBy4Urx
	9GG7MGEKZi8andQ/dAyThtjWAEG+JKlPHi1ZGKKimV9x1JQinJbNZtAle+t9t6B1XykKh5MYaCo
	a4Bn1kvfSvuyX
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id 5a478bee46e88-387520db8fcmr2128240eec.14.1796398707274;
        Fri, 04 Dec 2026 07:38:27 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:fba:375a:d40:ff68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9518875eec.8.2026.12.04.07.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:38:26 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Devicetree-compiler@vger.kernel.org,
	David Gibson <david@gibson.dropbear.id.au>,
	Simon Glass <sjg@chromium.org>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Devicetree@vger.kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	David Laight <david.laight.linux@gmail.com>,
	Julius Werner <jwerner@chromium.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	linux-kernel@vger.kernel.org,
	Douglas Anderson <dianders@chromium.org>
Subject: [PATCH v5 1/8] libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
Date: Fri,  4 Dec 2026 07:36:38 -0800
Message-ID: <20261204153756.1926794-2-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261204153756.1926794-1-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org>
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

In `fdt_find_string_len_()`, commit c954f9dd8357 ("libfdt: Speed up
fdt_find_string_len_() with memchr()") bounds `p` by `last = strtab +
tabsize - (slen + 1)`, so `p[slen]` is always within `strtab`.

Check `p[slen] == '\0'` before `memcmp(p, s, slen) == 0` so that
candidate `s[0]` matches whose remaining length to `'\0'` is not `slen`
skip calling `memcmp()`. On a real 855-string (11,259-byte) Qualcomm
DTB `dt_strings` block, this cuts `memcmp()` calls during table
construction from ~187k to ~14k (~20% faster overall at `-O2`).

Suggested-by: David Laight <david.laight.linux@gmail.com>
Assisted-by: Gemini:gemini-pro-prerelease
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

Changes in v5:
- New follow-up patch checking p[slen] == '\0' before memcmp() in
  fdt_find_string_len_() (David Laight)

 libfdt/fdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/libfdt/fdt.c b/libfdt/fdt.c
index c7cedfba7815..403063787873 100644
--- a/libfdt/fdt.c
+++ b/libfdt/fdt.c
@@ -358,7 +358,7 @@ const char *fdt_find_string_len_(const char *strtab, int tabsize, const char *s,
 
 	last = strtab + tabsize - (slen + 1);
 	while (p <= last && (p = memchr(p, s[0], last - p + 1)) != NULL) {
-		if (memcmp(p, s, slen) == 0 && p[slen] == '\0')
+		if (p[slen] == '\0' && memcmp(p, s, slen) == 0)
 			return p;
 		p++;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

