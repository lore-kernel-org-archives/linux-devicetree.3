Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337810;
	b=cphBvEe6/y+qMhjEWmset1HdAI+6r0sLaQGg//te6l6l+vri3bcjCvyYxXJgeltBGzrM
	 9PegAQJhCYRah479Dn1UWmjUIQ6INtpQ03iAtRbniHoUUJtVuD1QyxRsDFAu0kR2yNffU
	 gNZCZsy3mv2fEjIX7m4JWYq2m8rnYUTSgD17tpkWr28YCuvX6zVPq7HWaXqo1yu1VnDoC
	 3kVmqGPdHkAH7oao5seoT34cpMM4Qaxf1HY53FhhrAxjVMbwW5P5Ln3HBpUC1X2SpVKQl
	 daSS4qsWHHacAGdNijRso1KdpcOD1F0hUJrQ8jYTbZuUHfS9b71hcPohBY3o63wLeKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9txFQ39ziYf0yTzwwgVKIo4rzscd/xUt/PEVtnTvHb4=;
	b=eyoC9+3NZG8zs7S4NFROszx5ns01xHP8Yx1nRGah5GmE0tQOZGEPSSGqGEm0tKQxknqg
	 50Prn23wnWh0KKx0SlHHhFIXGMR3c3IZq+SVO6VysjUhyf7GDCveNtHyN9hUgs/npgBfu
	 kcyzXqxGcs41Y1v3IHNtpc0gH9pAOnLOBLBM069O2eVRATURHq74VdOAfGJKOD/4zpJwn
	 cG4zerVYH4zQLKMdCcY3x6W4nwbBK8vuyE0hOJE+7Qc7no0KHFolR0tAYSuf5D4LscNFt
	 z72jo5QW7UEv9aoRCA55jzU/2X6X9kBLWU6VRpfoenbzTX3+zgGvlL6DJX7/+IbQXpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F7SHDeEU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1967606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1967606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F7SHDeEU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so594024f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797337808; x=1797942608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9txFQ39ziYf0yTzwwgVKIo4rzscd/xUt/PEVtnTvHb4=;
        b=F7SHDeEUEMYJMXQv2j6b41zklYRudra/nz9I3AgqRLnu3J5XHXmcouqqZHdX4ZBmEx
         zGbvRT9yI6J9Y7U8Wyz2UT9qgddjZs5mihXetpM9catzseAUTAt2IX6lHZtNiiqncoJS
         nDWlR536Ti8Rz3zRCqv87rnNtNuo6kvhqRrkJr0cUDd808YeXsaM7wp7LQhCsS1E+uuy
         Eez7LOnhCzedYZ9FNwVkuVs3vg+14jgwircL+WVtjMlWrFQQQF7syQRW6uRjclom2EKC
         d6MSQEbCTjUVx5z5Ifj9lKuiipNuv7IWCi8aUq1HPbWkkDQgkRY7gdTiyP5PpIyh1S3u
         1hkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337808; x=1797942608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9txFQ39ziYf0yTzwwgVKIo4rzscd/xUt/PEVtnTvHb4=;
        b=Haq92ix417KD8V8Xqp4qXj9pEw8iXYWOx3AvsAgLSw0znIi/fKgwqkL4OT90Mc28dP
         qczYAk2ygoAfx44bNN/3YwCuC4ZVq1ZPYH90+y4Zom/L3Wc4TgKZsTbSi4JbIObEqTJP
         IHmpA/gLTxnUa4S3qUdf+v65XjuBBpElGvLQkH9uvflFgiXvDJfcCCaQ5qnGC3iEG2ZV
         bV5mTMy37E2MMhsx6Fv/BcS58+DFWuY35HHTcHh5dq2FAPueRRR+NvAlOMqcm4qbLQkL
         cmoASLsj9qgwzP+/uVZEG/MQuJnp6bJp2FwxWss37OsoM+dHk5px65DXqzmeVPveUcA7
         sW1A==
X-Forwarded-Encrypted: i=1; AL+hErFey0asUPAInB62Bb5S7AzYuw1Y8XeRGYjnL4EXPiyRLPV2ZT2JTy0lzfNQjuueOf3UhmTV1cRWJPGk@vger.kernel.org
X-Gm-Message-State: AB4q+uHda+B/d0Xy+JCYBtXrkeQJMpHfkrfbIpUzl+WOIAgKnbqZGLTW
	FGcZV8mTkeOsX6dSS8xGMA9uLE1qmRWujOKRmzPJwXLBd+ZyiiQWNPtYBakHhV7tq5s=
X-Gm-Gg: AZFdTZdVkjC/tC1vDFEp6ysfhO+PL1aHFXD79yXDgZVJrNygyFYJirWQ6Z31U7gh2Zq
	oh0Yad7J3EFKb4fHaRAJmPoGWqGZrPzq3zUecm5+22TpNXacA/JRXUJmxjJw9OOTLQOSBQTH9Xy
	szv3VcCPkp6HiN9qDcHAyfobqHCsqhmq8hX+5JzEoFvKz9g0jLvvnc00k1x4gX9GfeCsqBqs5mc
	JQpPYC2kW3Pi+nVB/GHYVfz35IINSeXpiaH31SWI4gBY110JEwN76wHtJR/VhOaNOCj1O0PDgRC
	WAk3nbFMEiz4PZTv3FWqiV1g5L1d1lQ4cdtvF+nClGub2K+c4pwyO+Nkd27gIXW1oLr/RhMs31G
	k9HeLvPSTzPo8xZWvCArg41UZspbY9J050HT5RxTN4vVX9jGNrbAqSCo4D9nL8EmaApzY/Jlz/J
	GvNFsbxhjG7UQS/FzDo9ki0ir/vsuWc1fqYplHQKNy7u2ITVMAQCCw9ZJQAU8/feHkM4EUPf+ji
	A2hZ4hkSt6kKa/59DQQLld90dxLY+TN0P1q2CLo+ibACT27q6yvtI83Qwibi15wgNN/DFMl/jfI
	nN2DyzSCfyPxMcBcXvEeajhAUJZvGCJzRNW5y27enX6ylqvOBNkT/I+jMc1k7QS2dz2GAU2sZe9
	TfWl5eRhaOAbT4zZpPM9GMEl3ES+pjSU=
X-Received: by 2002:a05:6000:2990:20b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4e55aca4b33mr12310568f8f.45.1797337808342;
        Tue, 15 Dec 2026 04:30:08 -0800 (PST)
Received: from localhost.localdomain ([139.47.122.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9e96d4347sm605128f8f.9.2026.12.15.04.30.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:30:08 -0800 (PST)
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
Subject: [PATCH] dt-bindings: iio: imu: bosch,bmi160: Allow both interrupt pins
Date: Tue, 15 Dec 2026 13:30:06 +0100
Message-ID: <20261215123006.81937-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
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

The BMI160 has two interrupt pins, INT1 and INT2, and boards may wire
both to the host, e.g. to have the FIFO and the motion interrupts on
separate lines. The binding allows only one interrupt, named after the
pin it is on.

Allow up to two interrupts, each named after its pin, as bosch,bmi088
does. The Linux driver looks up INT1 first and falls back to INT2, so it
keeps working when both are listed.

This binding is also used by PebbleOS, which is where the need came
from.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 .../bindings/iio/imu/bosch,bmi160.yaml           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
index 2cf8a0c7eb4c..a4a724a2bd03 100644
--- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
+++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
@@ -26,15 +26,17 @@ properties:
     maxItems: 1
 
   interrupts:
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
 
   interrupt-names:
-    enum:
-      - INT1
-      - INT2
-    description: |
-      set to "INT1" if INT1 pin should be used as interrupt input, set
-      to "INT2" if INT2 pin should be used instead
+    description: Specify which interrupt pins are in use.
+    items:
+      enum:
+        - INT1
+        - INT2
+    minItems: 1
+    maxItems: 2
 
   drive-open-drain:
     type: boolean
-- 
2.45.2

