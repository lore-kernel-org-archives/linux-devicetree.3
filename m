Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160955;
	b=D8wI8h5xNWQtMC6dFJYdwmE4TBKoB55rzF1qV61boZlgAAgtsL5M9Ybw38LNKe2Rdx9T
	 JbnmMF1hU6t4EDCZz+T2sbI1YbfeP4/mzQM6gmT2lwf83ioRVq7XSYdyrdZyMKwWEyAQP
	 nkVQE5FL0LkEb4XIkqEH9MGx/9LUq6DHAmZ1FDelX4KeYGWISNc8058DQldOe9G0OEb3U
	 3hiahbhs9GmRLiX84oN3Fp6dQ0p8dU8Mpd/XyFOiZnQlpUk5aW9exGUJVeujadgEFkjzJ
	 zgf+Yt8IxQaXwxfcn9HBm7W2ciaG19K0ejezly+5x50i/32oCO004FRKPW4Qzf1LBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
	b=obOFGqjTm7g2kUXsfDQRjLyhTCIIYWbMgD17mleqY334Nsr9d4wEvZg7MbX5btICUgWl
	 C/OwWGfNibLtQoe0KrhUyoWHa6LnQNV93QqdDjyhSLTVPi+ZezYDqN/KMsEiVb7WG0n05
	 yIaG6s444Ygl8CD5MDg9oQgEpaGezu6W8YVIA76CTC3urHL82TWy+TkHw00KPD9PiXDAF
	 llxmGWtAEMXWnGHR8gc+fZklcOf/yo/2huvLhwjjZZ3+nrGFgUAvyAZpe8SuR4Xhvxz+s
	 z5hrZkd6sHRAG1PurDoQMI44/qPlA+0rLDmURuvaPDYbhT1wSnPrXxP1U9VoY4067Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojLhEk5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF09606A338
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 21:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF09606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojLhEk5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so84640585e9.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160953; x=1796765753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
        b=KojLhEk5+n4osQjTJiUepPg3kheT7KHo4j9t7I9bvC3YGVA0d7fJQPZmnWxoXMgVXV
         Y52bXEDNpH73biC+lCQrbMtubexeYcEOUxns/Ut3ywlDBf/DxTf/aY2wTEUt+vBb1bd5
         qQd9bU0l9ecv41peNd/be8nLwoIn1SSPhIF7NpXQstrT1gGxeaO4ZuQN6g5eESxk+xDl
         5RxwAcjYc1hbWZl/jePTlc0gGY15ivrFX56mi5XETNRopHgSoX/DNANwtOIL8R946BM8
         PmqM2Bzw4h+g1R0tIoAFCNRmUJ87idqtNfgZKQcWhAgIphwNPong0l1c8pMoyREYBS7K
         2jPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160953; x=1796765753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
        b=u/MEJ1hfgSN5ytPmk59EqXM5uF5avJLWwHF3KJ3veuhWtKxyFuzrH3qfy/Mp8WZeM6
         kS9lr7vLmHHAD2zKxt6K8xvGJ+1wtGGOwzJQG57R2N9ns+Dn9J484Ir8pBl8aCUFSU5G
         3ZYU/6do+wi2ve4sFeFXEkS0qfq0A3A8pUrcCrscJPUouydax51exijkHxZH/3fqubuG
         4YdwgLP/M9dJManNdwVduZ66GpZ90+CogilmUi6IPYepw6LpRMHjwP6/6zjq/QHjMx5K
         lY3Bc8FVWubdR8PEj28JGc+YKFVRSHsHiZ4nM7AbsPOeHV/v5F5xxt0QQ1s1yFgjCB+x
         41sg==
X-Forwarded-Encrypted: i=1; AL+hErF3RhxXHOEpocUokJvuL59ZGkkRmB3NLF44P6PbF/UvE6A9CT+e4hL0nrYL9DjvvmePKlCN/tbmF7wi@vger.kernel.org
X-Gm-Message-State: APuU4Z+9OSHTbdD/yP0Go6EPBxQdCTNex9D877hVd20csuejaYiaOGkL
	exPeXFtjcG/YiH0ytIgsjKdqSOipC038n4gTaaieHUL8OHdkqwpFFVOx
X-Gm-Gg: AZFdTZcE+c5rt9B8ffjSI5wF06dDDj4kjQWePE6Yqoo+wCHbN1WcTOJm+kb2HlqKdOS
	tKJawbnbPua2M0dpiNNToEcxiiU8BeHma1P9e+z6pf5fO329poTioxO0r/IhwP+ZzIxDwbnn3YG
	1H4zN65MjzqQdt5n1ciQPBDtjRCj0tCyUfLP7L4XZ71qXPe6moYcH8FNVmYBIf6ADdi6yJnya4f
	pmd6wTBBi+gqTA3JBepLYKiUj4wJdn3dQ/KPBYrqAMcj6I2cHU7aaZP3R6LW9Oqp6XyA2vBkBKP
	vqBEWJLFoesf1xNZi3F6s+/Mf5OfV+Lnvinazk2UchNHIzz3AQmbqNiJqzNQHLhahgqoaGwShTS
	XUw7Ud+R7JoDuXTwVqnuDx+gYxFHZp30lWpkYmGpNKXNLy7AejCdNrrf2/xxGkWXugpnHDHYrrf
	5dSfcfmS6w2nMXeIfqQHGOBnUALN1KuEZUGYrNNi8+sBsWGwfRgUn1i37pdAz5RkmYaCwn/Uy+6
	wjDN+nMOZMURwh/zoU5lLvP0wkwXlh18nFCnnXRlnn/AOYbpmJeiAs73Vmk+JU/oDc7zwZmagQo
	bKwHa5mIyFaHa+szCBHSSa+tvVjYZ55QCpt6iqMm6sxUdLDn7XUNjz9xm/0uMpW7dTcA6jqOWnE
	t+56xbtCtpBLiKv/Rc0GyAoW8iqrE/m1UlgqTqGEFSAKxwAXbi1lCXH92hapgKaYpNOqytUMOAE
	4TN6L4/z4DVnxTWLfk00b99FFclWmC8glw
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr826086155e9.24.1796160953322;
        Tue, 01 Dec 2026 13:35:53 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:52 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 7/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Tue,  1 Dec 2026 22:34:20 +0100
Message-ID: <20261201213534.343361-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index 5aa1ba130e97..5727a7263eb1 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -6,6 +6,7 @@
 
 #include "ipq8074.dtsi"
 #include "ipq8074-ess.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

