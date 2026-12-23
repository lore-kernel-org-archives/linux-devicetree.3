Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797984499;
	b=blEKCYEbXdaeAxKzug5B+ry3Az7r9qht2Y0A8msvbPIHER41jC3zPbwBQN8t/BxfMDZW
	 HHiL8LE6oI1jXAN5/UnLhO0h7dRO8As5EjC92d8ub8ElNfSKzXQnhNmvtRk4MiLzkBA/H
	 mV8K9cGmCSEwssimWG02SzSyoS1jMY+YqPrTMUVcFLKayn4MJVO+ImBB9WMbtN3kCQe4Z
	 lOqvZLxQpNY+23VyT62qVV4LxCGje//LrdbHI5inb+5V82++Nipf36pHjHxouQuYb0oRl
	 JyO6LmpZyo0TUzdAaS9LBdXNYARX4YcArNjF+XsZ9YMW6bNpQ5SY/t7s7B+H6rz8pxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
	b=XpBfW9FUJGuo4r9ibdE4dKrJ9N00CoCteR5qLPki4HnY04pIzrzNSI82QeekhkFQvbQD
	 Opv1kknhgxs4G4Yu1/FLiiSbNI4NvR1iXu/FM9Rw8jS7JgsYgcmXWajvYu1GaqgBpnUBj
	 FYclPNGSYywGDSG1GuWo81zYUGlgHPXs5lOJMNbRqBvE4L1HxifbwHWxHftZiXnOvVrBv
	 dgrZCeJ59VQg7sIaxRjsbsdxeFsb41i4UUh1dlS1fe6tqmWOhjoDSd6jTUqWrwoVd9Xqp
	 TqLJdIhwtuVuxjDmhTtKGcK2eqR0blKgm3vs0e1WH7/fx60Lc301q66sU6hBXI9x5Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o7g3FUFm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4E4606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4E4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o7g3FUFm
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68048472f7bso189337d50.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:08:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797984498; cv=none;
        d=google.com; s=arc-20260327;
        b=p2fDgXXs1gr3xDmdS0IAxEFiv0052Bh3R/C4hzv3LLpoT4WUI9jama3W11NO7Y1HQD
         NsycwQ2zeBrmL/xoWQBpbVvrxYjrsdwuV94XNW8h2eKwJbzXz9J/j7PVHOwfhJ49/tq/
         /Gg+pQkK+HLBHmetUcbnH5VT0kGqYv4YLDfMauOz3juvOZ9i/ScAIS8O1tOBxVioJCjN
         9D0JRIeLebpSK4OclEhWpKRpowuvGnBJc4oG4gqXwo0oMmGMiXg8nNTJNSx1ytH413EZ
         BuZ59wBprQik5nTGmxvbgnxc4NFfm8mzt9y/kotYaYL8SJafmmYNzxppbA1e9krJ0t9p
         bQug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        fh=ygF5+gw+nWLLqIFxih/SrEEUpRuFfZLAJL8Tm2rIodE=;
        b=XMgPCd+8/2DxDpbgPlt5BJiqLiF4iUbeMUw84k9l2g+G4EltdGDD95DCinbOOh0XpB
         K/1Y+PiUHQVaCFgMJqUS29L4xL6TebyLxnuIatSccXTwQe74l6BTcH6Qvk4LsSXuibfo
         9iwpaOGfBQbt+63ENMiqQrJscKwHQAZlulcdteh7/UZ99oUrF0nTtdfjpHC617YVVxFU
         r2QHfN0SzVWXftZbDIiYQJwrV57jAk69KrLZIwu511XPeN3C4IFifxVXpYKmJoQrmIKM
         gDNLdYmvUQ5vddmgM67Hv+Rtv9/VDU66D1io4sOF+MEyJjL01gAH3SioDVC95awFu+Zd
         eMJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1797984498; x=1798589298; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        b=o7g3FUFmuCMnOPTuZRjblDdCOEpoVLx7pBNArtvnNVxQJO1/Z7CWTC0nXoZeGGFW3s
         j8uK0fCZgvmeGBeedKECUMpTAYWqBejzACJV1UjVqdm3wapn5QIVNRkqvMJ88QkJMkX0
         TvYOpLIN6M2f+ScJ8b/hi9A2md/3XEXZ4ZEvb5be1/KiW3zJ2/37rigkQFx4+t3tRp6F
         dbypeB9QgZHlFoyFVr0iCNZC2KoBV2Qle9IJSNlNOcEGzuU+Vd7O2qoPhFEmQbkDvwsR
         g5kisC2Y1BLm1FsfoZqz4ja/V7dVBrVp/yOr88tG7iW7tpWuLYxYZ0X9AoTWjUeGQvBV
         GSvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984498; x=1798589298;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        b=rEgAwIjHojhlzt6lO9FGHEKGTCwl2sO8W6IJsr0YEvbIAC+qA95Xr3mqz65HbTt8OF
         z34RwW6djMDF+M+OhKmiDc0dSs3SdP/T1uJbng39ZQFz0u+uQaP+4ACP9n5MGnCWNvCs
         TOwzpzFMa4a/Ytk7S/OY5E2R8UQkP+7dhgB2NV0z7VIh67XCARJEncKOz4hUL9cPuPUW
         aK3bEjBvCvVpJ8g/ZX6MBk+fi4MNqoJx7KkR84VcrFvJAa1WyEZ3BPqlANdOsU0HHkPa
         k72Hx9cnNclQYQ4eE54IusvhO5aBc2ESQGr1l38gOC+cZj0vpS0Npj9sWeY7aonhnCsY
         S/hw==
X-Forwarded-Encrypted: i=1; AL+hErFSB6lEGRSvhUfLFF6owAfwAnllQ24wbR4EyyAYYU42etPqW9IbLvZzRCKPRadUPOj068a7H+MJ/Szv@vger.kernel.org
X-Gm-Message-State: AB4q+uGnl6/VW8qTO087lkwvm1H57cMKkhmkxLexcsOvsJUDT8iEWogz
	Tni9XesSByoHVCQVYpp4/ZLLbxcOYBrlC1IveyEO//ZM/rfIXju0DFY1fW+HYACbypNui6T32R6
	Vji8HlLxv6Sis6/0aWjlqmecG24QnbarS3Aqnfq4VMA==
X-Gm-Gg: AZFdTZdwYxNGiWbYuyo+LiWjhGEGTPTzdfbbxy6ZTEld9UzTlqz2ZWLDLcjSpbmar2T
	T6etfjqjPzh3cSawBTsKtle3bapc6IrRNyHbSx2h9ksX5SjvGLW4dirpQVCeWR2vbqQC9fbeOLt
	hc6Iu+sB7YEBLu54+joDbwJBPP7FRqD+RZfK9m1ydKhWGRFbL3oEg1kOITSx9nCcaxFye+YMNBE
	SrKqQGIbjK4duml2QT8KrfBTuUgzXxN+JYsw4eW3d1l23Isr6X3TQI4c8ZJY8E4OOY2lAWInZv4
	MDVPVpiazDzhLTOl4OZjUkwnvEH/PgUcFCzkiWs81/Bu6rMQs+9/QQmz3XlSuZN3vbnjjVIu1x2
	UfJk6cu4LraJXv06MeFWx72Pt2OBu4qZHONoDiEjhXvXrMap44dmfXs84Lg==
X-Received: by 2002:a05:690e:488f:10b0:682:6f2:4cdd with SMTP id
 956f58d0204a3-6820eb75207mr1954160d50.5.1797984497656; Tue, 22 Dec 2026
 16:08:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: EMCP333 <emcp@enser.io>
Date: Tue, 22 Dec 2026 16:08:06 -0800
X-Gm-Features: Aa3M54rBKKWrZlr3xvWgb-YRu3E45XztbRMAdq3LjPXW27ZBvhzSbzOYQ36ik_s
Message-ID: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: dmitry.baryshkov@oss.qualcomm.com
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, ulfh@kernel.org, luca.weiss@fairphone.com, 
	iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, m.szczepaniak.000@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
with next-20261221, your a3xx CP series v2, the GPU enabled in the
hammerhead DT, and some unrelated Nexus 5 fixes.

Display works: the DSI panel comes up with fbcon and a Wayland
session, and it survives s2idle (with an mdp5 resume fix, sent
separately).

The GPU works through its SMMU, but hangs under load. 30 second rounds
of glmark2-es2-wayland at 800x600:

  glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
  glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
  glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)

The GPU SMMU reported faults on two occasions, each followed by a hang
3 to 5 s later. The first one:

  [ 1142.074228] *** fault: iova=         6fefc00, flags=0
  [ 1142.074285] *** fault: iova=         6df9640, flags=0
  [ 1144.944635] hangcheck detected gpu lockup rb 0!

The other two hangs came within 12 s of the second of these, with no
new fault. After each recovery, adreno_idle times out:

  timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682

Runtime PM seems to make this more likely, but is not required. In
earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
0 of 16 with power/control=on, but another boot with power/control=on
hung twice without the GPU ever having been runtime suspended.

I have not found out why the GPU accesses these addresses. I can test
patches or collect more logs.

[1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

Thanks,
Erik
