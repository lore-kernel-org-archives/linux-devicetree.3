Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337793;
	b=f3SX6baml9ijwpc64Pr6NzLQllfGQfayGCaq6SaajS/dsh0D4hw9sKjoFDVSdN7zFwX/
	 tdJtLYkmrbbVRityIX6ugNqXPUJW8PCZROykGm1JmYkwJ5QpSa0p0c32G/ttsLy+IoPtH
	 kd3S2tiyzVrxeKBzV3dxavW6LLcg08liiKEoB7Cq/0iXPneI+2ka1vW925flp4afcCdH1
	 VKIjhNXBKooMIomHegstLodEoAA/3MEvDOtCZkjE9vctLjx4OAp04atT3IPl2rorrgLpR
	 Ozkiw5dSTGjtYlIx5WKremjV0GRM5fwQ85xDQqkZIQzy7eoB3gKKkfcRHk3LuCG31Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iqB7/U/pEBtWNrcz1/fNiYA+VHeGAXiXLVQq9GW7R54=;
	b=4/J5j4hCHip2sH7QChhVMcU5DLYweZ6z4PT98txLIp86ggeh8WYOKVdxpPy3YFuvleoz
	 jvUlehEbj9m///X6OKYivQ26Wa6nrvhV0obbzlpBpt1vv9vUUb2M3VmI9LzXiShhw7WX7
	 G6SKQTFySlr7k8taU8K+lMVmU8QsZucz1mb89VexpIWDHKY3sNCsdkyGn9Jg7rlLXCfOL
	 o4fiAK0Gflv/KCUPa6ibtljz9/EpSlcRVJaUodQ2y0javrj/vGLyd9yFnJMNyP2CTxUnK
	 VtJT+d1YYG972FZGvqD1WwZC/1lv8W0doGDkU2QKuboOH4UaxIw+NrZQYKY6tAcN72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UFjgkgXR;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECE2606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECE2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UFjgkgXR
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so556287f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797337792; x=1797942592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqB7/U/pEBtWNrcz1/fNiYA+VHeGAXiXLVQq9GW7R54=;
        b=UFjgkgXReyYkxsshWfa4InERZYUxHso/WycUbGoUbzKV0lzG7UzeEteizySINQ078l
         cUyuVlNqx+vaLGOZcwdVmkUdnFCHRMjnw3AgxSrnLj6GoF71GtHwzE81ZLyyvOkMytfE
         c7IGEM2OmUP1gcE1aDH8Qa+zqW9k3qu/NdfZ8mvLhjiIf8pwnJGX0/4Yz0X9IF9BcWPs
         TYsTWX5ek0x1X3dceP0KXlXcZI2ecnLs55HY+krtgbv3wK8AtaUa/iJskPUoHKE0odt6
         7b8OEhZ727Bc5qZ1W4u4Zarq63upQJP/fgU2DVbd0+aQaCz5NNXPmhZY0zWRvn98LRuD
         7dAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337792; x=1797942592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqB7/U/pEBtWNrcz1/fNiYA+VHeGAXiXLVQq9GW7R54=;
        b=o0pUEBjWKb28IFyU4lXGl/Il0jFBhdE77BvK+ZDGhdOLxIUhj097dNSpHyu1xjpuRA
         XPLxmnnfJlmbGzQEyudcaVxQE9n8MW08+XB+lOx9gCzkKWnVwhX7FfffQk1BHgsjn8yh
         t+tefsDjTWGOUfWEfzYacLzkFdU7tT2hTbY5jjAt6sMOS7yTvkv/J2eBko0ofR0KCJMM
         P+TUftqdJdT0IPX+Io9Ip/1XviUJv9HNkq4jFGqxIL9wyn3QvPUJoWv9+RWwAKvQJaIS
         4XEk8K3uRfTwJglUFcLZ0vbBFrH8FKNOkqAOhB9D6dhaJ2GX3+D+s1tZKzevW02ZKdPB
         GTjg==
X-Forwarded-Encrypted: i=1; AL+hErEqa0FoPySTrAv6BInvAbVuj/UkGH/dWPI4lMIBunbsTvVLSZZcxB9fzV4hkNDrrBdMAC66eHKorWJn@vger.kernel.org
X-Gm-Message-State: AB4q+uEvcXPA2bDL1dJ+r4rFCs+YPaKfEdNKMthVKFoXIUaGHHd3+OcC
	xoFZE8cQxCjIAoIcTBXp4XJuNZ8uA6KCV5KH6cuHXfkBa0b4wAxdvKHzV7vU0S7IFYA=
X-Gm-Gg: AZFdTZeUxcEvFZUmr7TiuXfH1KtLaPOc1xi26INVZ4o69lORsPfeJ8wr3QmMn7509jS
	W8X+Pl6u+LH4VJn2S+wKJuLA2VB/pteOt4guLzDAO5H9RiV9wId92Hqm0ceQ4kTQrAzA+OU7ZIW
	OsjAW26ll9OJoQhJ3In1IsGWazvv6Qe1oRAhQLQUKV3H9wtTFe1DihUfy7r+EHRH26kNlef+/6p
	a/h4M850W2qdGFwxl0mtrZxPv/wtM+0C10mlUOx84wwuc1fhSDp1y9jQQgt0riRJ5thpdv47fE7
	P5DCxeXVLth2qvewgqMDKO0LphtPK/bmgkbqAn/DsGNlGJqdSjfaJ8HWTtxSaErbUmDd1xRDkaX
	aWAUCfwTOBCH6s4/jV++XgEtq3G230jqvMTVA/0RYt7IS/1mv5H/jZFPBKSyA1oZ+OKlvkTC17+
	pVyOcDdzo402T+WpPNyxeDFShpQSuHjmQdWkQ62JGoKCAYSiMWYnVKiljCNZK0gwCO7poEwGGmo
	24aiAaUHThXSUPACdnsGXn0EIHIU60KLcbwTGUGfUnMtbW/qM4TAzTw51m6oSAI2m9W46SiK4Rj
	yn6t12CzxIh6kWdJZIx6p1DkxCLBvhoYSx119zHhpyRclehhcj3ceaSpC+i62fYbSiH9iu2rPED
	fPOoO7k4nz9xnXQAO6SfNV42YmTZQKCY=
X-Received: by 2002:a05:6000:420d:b0:4e2:9ee6:1124 with SMTP id ffacd0b85a97d-4e5572ea5a3mr18504591f8f.2.1797337791613;
        Tue, 15 Dec 2026 04:29:51 -0800 (PST)
Received: from localhost.localdomain ([139.47.122.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e97176e7b5sm2344923f8f.20.2026.12.15.04.29.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:29:51 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: iio: magnetometer: fsl,mag3110: Add mount-matrix
Date: Tue, 15 Dec 2026 13:29:47 +0100
Message-ID: <20261215122948.81882-2-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215122948.81882-1-gerard@teslabs.com>
References: <20261215122948.81882-1-gerard@teslabs.com>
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

The MAG3110 measures the field along its own axes, and boards may mount
it rotated with respect to the device it is in, so its axes need mapping
to the device frame. Allow the optional mount-matrix property, as other
magnetometer bindings do.

This binding is also used by PebbleOS, which is where the need came
from.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 .../devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml      | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml b/Documentation/devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml
index fbe8c2eb0857..92559b974e3e 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml
@@ -23,6 +23,9 @@ properties:
 
   vddio-supply: true
 
+  mount-matrix:
+    description: An optional 3x3 mounting rotation matrix.
+
 additionalProperties: false
 
 required:
-- 
2.45.2

