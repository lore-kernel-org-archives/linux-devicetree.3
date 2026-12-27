Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377098;
	b=L/tYmJTS+RSnOaO7eAKI0wdGvZOeVrL3P4KUxl5c0KkQWlY7GP6ErIi7u0pmIh2NDQEx
	 qTJC74sRsFPQKN/1ZaKfksc11on65XLWvnvDhsiMANU0B/MQCU7QrcjEbQMp8oHAEktNs
	 B69+XfpCvfb0vIi/yT1tOkL8pykIj0R+rD2tlCwbr0XaPLvR8SKYtWaDACxwgswC3k7cq
	 3ar9+qYN+o0kd6LPlQI9a6DNDXlcWQ81VzIcERFPbtDTNHm8Ac2TiLyR2cEBTecxS5f5x
	 8QrS/mFTCjP43KNwIMJMXg8x64Xdbn4KG0AejrZzhzLGiv9b2aEOTIEyeI0yvz7mxQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dHRfIYWfkubHcmdOQQSf4ixe7yJtiFX6D9+BP/cUIMI=;
	b=uHOUqs1X+nVqvJGxOlgLfemaZ3CyqFY/b0KVLB10fkhe5B6n2N2ADom8fgg4zVjhWhJQ
	 AmwL24heZX+h9fCEqT40enX8UeW7zY6x4MocSN/0yPauJas9aJ9Sb6VOY7mjxQfGxfrnu
	 pG+KrGJk8EX2XS7h0M5NMlLsG0xxJI7QyuOJgOaDaL4tAk7nGmmc4Y4XJqgihivhwd5Fv
	 +gIZufot4tKXonRwb83iKX+hNaVVUwJle8oIZ3ilpXqq7bu4zM1kpFWz8g+v1F6Nulq8+
	 jgihL/or7yvRRhhuGrcQAzWuJjnDsts7BFJndltRw5nGMlHhXYlgi9NhHezlhNpWZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0ua+MD/R";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7432606A320
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 13:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7432606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ua+MD/R
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso9972041eec.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377097; x=1798981897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHRfIYWfkubHcmdOQQSf4ixe7yJtiFX6D9+BP/cUIMI=;
        b=0ua+MD/RY3zOCEVX2Ni4ehuWB/ciy9GXFQ+cnXHy7Idi2MgBpTUAhtIkWMbDeF9XG0
         xTVt1WUQS9DuBt7X52GGY4rMUDKfIxCF45yJv2KxpC/Q1IwuU6wh9B4YSC6sq0H5Y6wS
         0f1h2cUZ+hnNFvLt37uRyvE3L/khvraViQkn49GSvRyImBCt9DTp1ogTuVrKUhRLHfjI
         2HrBnHX/L89aQJuqiROxfvGQp0jlt1KGduDzjEQTgDsaRIQhD6bXQe/rIOVMeiPYs/Hc
         wNLAlgHkatrWqiBqJfq2wxjoYYqmsv2pbhNM7qcYT7jJ9wlXZ1CVBrL51znhjyZ/6TII
         tkPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377097; x=1798981897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dHRfIYWfkubHcmdOQQSf4ixe7yJtiFX6D9+BP/cUIMI=;
        b=T5smGGOghcpg9Ow49J9EwRkguuX2L5iqdSw3QDYVD5w9JmiSSVUQKN9rnd8EQLxOAm
         KyaplP03t+061eK991HfkU8Hlzt27Pxt7ntbSm6lUeA93nOgwmkrysDKYNGu4IjF2YKQ
         cKv+mtx24kk7DVACqynleVcLGafpQOO2XdA6LWU69wO1hWMD9iW31JS1ErFGv235mT+V
         5BAb1E4XWZgLqYH2g6D9xd3fyA5cqmzo+4K6bB61wnd+8pP0p/7jY2fOfq6cFtNBy0L+
         rMm5Ma9aTi0/xwED7HeWCZzLL1PPlMZBn9HtvYu9DbTh2qHPcf5Nom9aILZOZUZopPa8
         yPWQ==
X-Forwarded-Encrypted: i=1; AL+hErHl5QAjzz75UFbGoUphnevsgwYk8gU3KV5J9Qcv5lZE0y+rY/xVFpicBxJEe7dSwvMh4eKfUh/6Cbsp@vger.kernel.org
X-Gm-Message-State: AB4q+uFj4WV/1KAsMsRojkWI6X/1m6a8GAIvQgC3k/0l+tnWFMsyhfl6
	pYecgSApjvpry6NJeImPTHWiEaaeuUKgmxIWNRsiaGVzuBNmAj5GEfSI
X-Gm-Gg: AZFdTZcZVy94lMmMuiHAfxcz0jDCy9pq3o+RNnjnqHaGGXljm+kOXGqFCs3IK9VO6a5
	P8C1updpyzq/JLxCTTn4FfYJxGrtXqrgkaDqpJfocrvzHZb66J7ueBgPvJhCxEVe/aXhTnnqxml
	fomL3ETj1eVL5fc4iEawynxGwi8Oe/rpXqOkkXvaml2R1yAcFDmnUcND78BYbXv1tXthWvTAPJr
	7bctAuZkkl1ewFjjcfK2jx3viDPECeRiwQGpGbDSrr2hIrAV5LgwrxaQwbYU+l4UFpJjJQZ4z3l
	BgliAMICFp6H9dagCBgDqOAuVRRmSxLxxIFIzXqz6Y5XJNe2Hwlt6HzgLn32A4TBxCeQ0fLVGBD
	mydzyGLrQ3jsJHRNO6IVYPA+TCYYaRG4xaoB08FMTQopwfQxVa0lj8ZB74J+093nwFTV5ejhIny
	WXvoVc12APRvD1/bgBK3APLnpMrtJAQWR/GQLL6m94zrci4PGVXT9LqpJ2eWKt6hc++tOcsrdxu
	F6dwm3baRBx76kwNAjTkw1bJZJe2ovzGydI8/omPq7yLSKxTmhMJu9NFhGi7vXAl781RBZSmZgc
	5zsiUn/Pa4ZU+LWz6+JbvahS1NmrEIx+9pnSIuM5oMkAbkq6GKbXRy3iVLGlWLLhv6jcLQ3bovw
	mbKPPt63C6lwSVwK0eKU6odLWDifQ9NDDfoTWQOWlB4UZ+SpPsh8fBK/zl5MREbPIhL6N2rT7SJ
	5cWPPlyTJm+LVsgGgNYbXlCnXZZrVzFHpA
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr27266261eec.20.1798377097054;
        Sun, 27 Dec 2026 05:11:37 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm31761798eec.7.2026.12.27.05.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:36 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Troels Vognbjerg <hekatombe@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix PDC extended SPI mapping
Date: Sun, 27 Dec 2026 18:41:31 +0530
Message-ID: <20261227131131.301-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
References: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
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

On Tue, 15 Dec 2026, Troels Vognbjerg wrote:
> Correct the ESPI mapping in qcom,pdc-ranges so that lid open and
> close events are reported again.

With this patch on next-20261221, the lid of an HP OmniBook 5 16-bf1xxx
(Mahua) reports open and close.

Tested-by: Rahul Pon <theflyingrahul@gmail.com> # HP OmniBook 5 16 (Mahua)

Thanks,
Rahul
