Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016399;
	b=3uc31C6Q7CFZV0FYF8gftxu8ZAUNsjxcHokHDviexutTmI0i0PCT6d/+HO7a8XILXaj+
	 lnPKhWee1XzrTab5WmXf8lUJcAATG4nXwWBmGPnK8USzq8dVu5DZ5+WsUQe6QOetju+mO
	 NCLNnE7JdBcxSr7wcYEf6CGxoousjO087W7++mvZOcDFPIoKAnhamYBQwZv2ppJBUkaQT
	 lz3yrSv7ictgK+KnDXFzHyRa+4vWkO+Pgd5Z73Kwe/0sOZvbwOXigrw1WwTMt81yzhgnm
	 cdXFeRNsIi5IcVvonujPQqCDPQqg5uDbXZZUMJz3zZmk0qX2ZMm005Da+ZO7HnsCeyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=;
	b=q+g6gNGYNTApp0HjtmPkcNZafXCOzQZDZN1iAt9S2rFrUVix1GBl6RHru/T2PZHYiev8
	 mYdvrB4HEJEbZDLGdk0p+16N7X72HvNKq81lwTd5j9QztwuOBrC+egSq0OtMKkRaP7I+l
	 l+MAEMGPiN+dSQHSLDfCGaULINuYkpCho9S0ff9aYtIpHPZyUKJTYUiI9ZQPorH71j7Ro
	 l0XBSB4IBdVlCOs1jaEFyJ4afWKJg6+41j2vyNhScA4h4Ex7n9gopqIwcCXqocRGSqofM
	 CwLft87pi0wwUbWC3/8sxE9DjvijTB17/7B2g9YxPzLZBJBBn8mk6O+LXjUj1r9sOtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ35fRuk;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719DC606A691
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 719DC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ35fRuk
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so3378934eec.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016399; x=1797621199; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=;
        b=RZ35fRuk3sPdH35qGwE5+UppCquprhY4huRmbcFP9OWgLigNwlO6BEF/zmAvJLab/l
         /jZC0DZVI8GVF4GVwfdGcKujsiATk8tvl8o6egZ5Gy83lmAHTIfzEogHPHjPyJe0tINM
         ROfn/mBKFZUEsF4qDGfe0jKo1v2gUzcL3/adHEicA3QKvgcXlOYq8I2fephQZ0zF1EZf
         PgEtGviFFgdLVuNuuKKtum6boorknlOI0GeLip0femoYRJE+ViuTaFVzOVTdE8ogjO5t
         cZxnNAACtgqjDTQtmvsPI/yup8xnJxIL2i0voFd+0G+izzIIz/kCkOtX04UqfkLEJFdu
         NXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016399; x=1797621199;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=;
        b=U4/rahnptu5d+oAYmWS15vJRF3TV3JnUG6rjH6YpUNyQtkZV/8GFO5oxY415K12p3W
         wQruMY6/xL+cuhxIzOeDAalxu9nTmBM6JF9m848hLQTRqmfpFiYny+6ygqwlxoGQBV4z
         cJ8ACjngZcvX8lV4B5qjyOo4TW0vknnEw9byGidGgxQvwV5YDMGiU+kXyiLrUIDsc+fP
         y9/E0zh6Q+yC8DwMy7+sLChMGeL1yq5F1NMXTofPNtaBN3sxsHHjlSsHTjBXHi3cqzBU
         wQr24uI/p42xElDTWaJL8sCxDAq6gdVupmz6ClnNu833SO/PW6LEkVgVWuJiQ4QBolG/
         660w==
X-Forwarded-Encrypted: i=1; AL+hErER2wdK+z4PJVcPIsqlLULgw+JxbY+ZhW6Qd5Gw42F6TLKAAhqRvaq3/XttIezH6EqDxm3rGYCfjRSo@vger.kernel.org
X-Gm-Message-State: AB4q+uFk2+Z3TSxXLyUo8vuYIRNuB6TAlIaXrhL3oZusOgeJVpeUGBET
	+yS0/+FyapB+2b4LI9Vcpwhh/vueI/yBQv3Ak/8nQLBG6S2NRDkBHcIEQSNYJr4i0OY37wwfMPi
	fHMLTqjRZcGDt/fEQ/CERZw==
X-Received: from dlgy19-n1.prod.google.com ([2002:a05:7023:c9d3:10b0:1b5:d4a9:9c68])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:510:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389e35db517mr3903786eec.17.1797016398283;
 Fri, 11 Dec 2026 11:13:18 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:14 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191316.1122535-1-ericchancf@google.com>
Subject: [PATCH 0/2] coresight: tmc: Add Embedded Trace Streamer (ETS) support
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds support for the Embedded Trace Streamer (ETS)
configuration of the Arm CoreSight Trace Memory Controller (TMC).

Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
buffer; it formats incoming ATB trace data and streams it directly to an
external output port (such as a USB trace bridge).

Patch 1 documents the ETS configuration in the existing arm,coresight-tmc
DT binding. Patch 2 adds ETS support to the coresight-tmc driver
(coresight-tmc-ets.c) and updates the TMC sysfs ABI documentation.

Eric Chan (2):
  dt-bindings: arm: coresight-tmc: Document ETS configuration
  coresight: tmc: Add support for Embedded Trace Streamer (ETS)

 .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
 .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  41 ++++-
 .../hwtracing/coresight/coresight-tmc-ets.c   | 157 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   4 +
 6 files changed, 202 insertions(+), 10 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.56.1.987.g2ec0ab4260-goog

