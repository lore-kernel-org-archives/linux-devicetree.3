Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419218;
	b=n7fwzD88OkAcHYRybDKPRNWSxTXMDMYgCgVkpl1RuA/e+HNRyqH2jVaL5ysokIKfAssP
	 qQJR8IpImaavA8+vJhKpO+qxH6CUst+OJRO9QSTUli4Fh3YKl7PfTw1sKBsrCD7mIozh1
	 5IWf2VMWYwNYbKq3DeVO9dgnsnSyVpPinJFh+PAzBAqNKRCI2n/2Uy9RnWyShzQRZk+UD
	 Xxmr5pc9r8QKIkAhKJmlIoc8QPwJZRGuOREJGmNs80fo7Nauygexm1X9AMYb/vC0v4aT5
	 Lmvxs64jFsMLou5Dktv/i3tbVFyyLkGqK5vzSodERYzlAIqtrqjq5oQUPeVpCvTnqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
	b=zwdv08NE9/+Bf5KVz8A3HxjYwGskKnMNlIqL5mliasSwqHnlPOyxg515tVzbKl4xN6G6
	 Zw1fVAj/+z5nkLl6S6/b0sIg8DQaRBBY4bVlyM2upqi+QljOsE3ICq9fyOrfmvzLOa2bs
	 EuNMVYMUq+LKlM4GQhqgktMUj5ZAr3g3l7T+NQNpxv4Tz5R6bIsAagIfM8phKPJW1LyBv
	 yE+dbnKKrpeXzLSraCw4J0kZVA211PuNECRPxkkjNwIJtEcYzzs29f+5HzCvVNWkTSkmo
	 B55+424dyVVPp682YDJsuvxYGtyUlSYsEcfQzPT76/usDhNTuxw7hfO0ho84fdntQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVrcHTfg;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089B1606A32F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 21:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVrcHTfg
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f07a960666so14070385ad.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 13:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419217; x=1797024017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
        b=GVrcHTfg3NbRcpUTemojsyOR9ennv+rkXAFpf/7PiP6LjTN83W69ELiKJYGFL1NWdq
         Zj+Qg5D+8E+Wq+v67DwsurdKJTe2JBPXAPU5qJSvpjWu3acEYFJJg4H6mck9uETyAH+B
         dPcj1tj4pjZC7kCIOzF1ZqFy+CDy2UdSdiBtFVPDTl8rPHiJ6yxno4ueY/3CBrxIUoJ7
         691YHSSv8xQs3Yzb+Ot8zUM8JEm2WtcecnsDI2sMEW+kTpjBaAk4I79d5Y9B0+HB5UU5
         zwaQjt6JMSa8wpQvNiEgfbTmOphTaFpkGdLq1PjW0umCM+XAcsPNNzXKOVxMZiIpf6dt
         aJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419217; x=1797024017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WCWC3qFSt2V3nGcMUDlJYb+Xi5EIovDELu8giOdmeU=;
        b=Rw7IV5DOGoEaLMK7YzMDleTiNyz1gpDB4Ap+9lpMBKVKwlcyagllbejCZGo9mB4OYI
         cmyVHoA3cTAtqO4GmdUvF+O0U2egPFEXR0McSKHJkTwHNU/w+WqK4V0EgLV2tsryks+S
         KTNg3RJ044/CLU8SDJRJbvp6I7OG2aMBeescpuj0XVTV3B1l7UOZJ8tqtB35ib6foJqH
         TLQ3iJ8muMeM7xpMTyRJ9fMlTLM5wH64yjF8D5S3KA7tHK8nAk0WunzS8CB+8NC4MocZ
         j/HYq8lYg7yDRLyXje64FAvNopj5UnhJM/OOdh6JKPW/FK93S5chLB7nbjgzrJiC2P5a
         Gm4A==
X-Forwarded-Encrypted: i=1; AL+hErE0HW9h+fFI2UztxsfH/PBtnqq+g63yMWhvs84ELWefYJ2L+TBVWVwhhFmVOFcOvbMqT1Z6WtsFm61o@vger.kernel.org
X-Gm-Message-State: AB4q+uHNcOQziEnPIQCsii0r1/itmlbkPvP7dTtEApr+8pzIsCAw1Y3L
	9t+Qfzp6GTXH397/Dq9UcA2lMRM/+G3nohK8Ep4oMFjkPA8jlh+hphT5
X-Gm-Gg: AZFdTZfbjPIDvn6kgxrYfYIT1UEqm1UT1vGba6t55F6sxOOFe6c4Thahtm8ew6iIR2V
	pPbvqM2AzKdDxWPVuZFlrFRY/pa8bgEffe8oFmuI75BhftwcZynqg2ZMQ313Fn/S7EkLLEeOlug
	Xdb9+5zEo2+nHb7Ik0a2XF8BcuOGOvfJdCguWgjnuu+0yoNKW6tD9Xi/LRk5341oUuuHtRv7kje
	wNEQJqeKiXGXjWb5kI1YcHnuPOnUOqTFScr9Lz1+4RuNLkhHW0RkPAD4u0ixmHiIgobYXDOhgfL
	4LOjUD3NRXlmiAZIffXozAKUStrfJyi0MqJWAJpbpz7tXc4Er6T5iCE5lZXt0kUtzRUmuYuXp9V
	wKyMZgpfwFB9pglCUAdqlVCGc4uFIDo02YqGLzUBZZcRNzre40tBtx9iZN13U7zRKzB9Jskc1Sg
	ICtviLpSde2IfzxEi+YcWqxXfQ0FiX5GsoNXE85I0phHXYPKRCTAxx5KN9b2Za18WYuusatTN3b
	6jdKKUAeM1nrG5SBC9cmrqUJeQHSV686CWsyXmNZX5fAPJVX8WMideNfA/wFUx0wMV26AyfE2sh
	mKEtnPgBHzsypm/npRfjc9JF/Bt/Zg0MX9G1
X-Received: by 2002:a17:903:908:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f1b9eabbcbmr32135065ad.7.1796419217243;
        Fri, 04 Dec 2026 13:20:17 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967a2bsm18102185ad.68.2026.12.04.13.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:20:16 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 6/6] Input: aw86927 - stop playback over suspend, close and shutdown
Date: Sat,  5 Dec 2026 06:20:14 +0900
Message-ID: <20261204212014.1760-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261124045040.559317-7-xiaqinghuan@mail.ustc.edu.cn>
References: <20261124045040.559317-1-xiaqinghuan@mail.ustc.edu.cn> <20261124045040.559317-7-xiaqinghuan@mail.ustc.edu.cn>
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

On Tue, 24 Nov 2026 12:50:40 +0800, Qianhui Xu wrote:
> Park the chip in standby on suspend, refuse new effects while the device
> is closed or suspended, and assert reset on shutdown.

Tested v4 on a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with two AW86937,
on v7.3 with the whole series applied:

- a 5 s rumble on both motors stops when the device is closed after 1 s;
- a 10 s rumble stops when the system enters s2idle and does not come
  back after resume;
- short rumbles work on both motors before and after s2idle.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
