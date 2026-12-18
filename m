Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633051;
	b=PvaETGaMVPLKnSUUsk7F4Z/gSC4HATkF268hBI8JhRmyQc04Qg0q92bAf3JEXx/JsA0e
	 vwsif8PRfH5b23VAiFb/V/XaxeRb1Z6u9JtZHuBp/E+1h98tLTrGbuldGqTWSsD/n9Ojq
	 jWDrEsCVde1g2a81nwKLztDj2O+hOHAocczNU4A7Bg9mNDQVGJSopJuT9WeWIeozd1W5n
	 06KzJ9j/svnQNp//AfniUsuDSeqFrlkKVHPpWinzr4NCwAEGTPKF8Tf4fATHyfPePe5FT
	 M1gENAEm/UNEX7+G8zi3JApft+ZEpPk1MyH7qfpHrbmml8qIo/G3jSNYhxevRGij7FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=F+veUeLFMPbTPorAh6hZ0+doXClyGQi491we261vIo8=;
	b=IwSCdv01HLQ7HzeJOrNZE5QP9XpFpVFXrNMho4osN+lAq332sWMnKVnlAVt9sLbbYcRu
	 bKLY8Q8RZM0L8cKH2j7gTH1NpV5cO8GXmINHGOHbPVH6x0AbbQhK3fB6X5Rdxuc6V+Tql
	 yN6bj8PPMevtkEbyvpm3+7j8WzLDsUE3u1EcDuHkB3kHowAZBAeDmFss32uP17yT0i2Lc
	 fPZ00SUJUM8zq/c4kCWC9ptz+LqSk1e1QxY6VMCM/v5w8S+EQ8kCXYUJNB98GwT2tvZC0
	 r7udRRlS0dM31Eido06fayNXV8gCKIvHPcCSktpmpJ02k3r9dZSTendkF8oHJxjKOBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAY8fqBi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BD3606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36BD3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAY8fqBi
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5198302d38so386978966b.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633050; cv=none;
        d=google.com; s=arc-20260327;
        b=GiYOLakoqI3RUJYkiHTeFpMood/lHZS/urpOr2oB9dN3aJ7FKKPpRmmiEbJSF+ys7Z
         LS/f3ANnxqBI4F0QI3QU259eUV/0AUkkzm5S6TlBCMWrnAPZ5drHYahKWhh39N1fNuhZ
         zfntWXPvU7yvhIvh0XGR0C7xGT0sfn+aqnMM7wQ+bBihkfWDgzNsBkwLURX/TTUkl8D4
         IRxO8QSD0l10HabhjUhAkrlwv+W7DE+1dGJya60KY88v715iqYxJyaXV/Ur/k7bmS1qU
         lGvkudSTvWPmvHJUVwAMwkJ57W3+az3EfhxTHJCeH5L8hi1/0adHVqFJtAkU65nAcaO3
         6Zsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=F+veUeLFMPbTPorAh6hZ0+doXClyGQi491we261vIo8=;
        fh=1MrTf7L7R0msRRR6eaO3hdmMOv9OfzjcUDAEr2VmJck=;
        b=n5fO3MOgxJjTKfVkEWuNV/XhMlQgL6wIlq2euj2e/MGiqvUogY82xR6DwgF/C5b+Qd
         tOsQ5f9aOdLvaUk0tVLdnrv8Hc7uu0FI8fkcS+A+5tb08gHRYDRjlE09heH+gNtrIBc9
         ZB7txIz1gqdIIX7iXg+gPo4hRA8349E7fe6vgo2ceGhclGSb5d8HRhi+FQxE9w4VeCu7
         +pmeZK8GzZTuP7Stq+GGv/m/pxEvZOi8x+CKFgjYnttVgv8QLyCQ2okbl1K/sIrBO0JA
         dVjW+lJ7UnPKvyMK1rfwAKykJ3qef6ANgL0o7biq0dHV6CR7KJZMA7ApU081j4/Hu4rk
         YedA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633050; x=1798237850; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+veUeLFMPbTPorAh6hZ0+doXClyGQi491we261vIo8=;
        b=TAY8fqBiMBsFSkpNjIKVPK4Zv4rPVy1+mtrQtYGmwuNzARNDMSikFOPquskcxmn+EE
         FFH9Jka9HrzUjXVYmB4nUntapN2LltSumFiOgK3PARPxAtKWzCWDO/qZ0P8KQjV24vxS
         9lL1Yt+5hFOldTKh+6tRt2LloXIOwCC7pOZnDyxGEDdttn3S6kHhNNJQJfxriyVAACb/
         bqIMu7neIe5amEjuWc5kyaWZJ7iHlfTEzsRjnI2MUdzF5A0eIX6B/b0WRKAdzrcCplIW
         Vn9XEZXeKoMPBYpcrRNG0e0JC5eNzQJwQQiv493TMKbuxxx70ufFqyBdxzk6aKAjx+Qm
         b4nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633050; x=1798237850;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F+veUeLFMPbTPorAh6hZ0+doXClyGQi491we261vIo8=;
        b=fwro+fqa09qZ/mfkd4EaJz6fQBiwkx4J+O3vpOxHeH4yx6sCH/nKD0kEY5GUpWtPUL
         v9ic0z5KVLcRuC/+WlUu6rjwaCCV1D35enQV4IGpIJamP+KyAwBwX+z/Fo5YulcCAk/5
         cjSKzk8RdVeDQGYl1E9Hq2hxNWre1UmwnGB/+Xn/57Rfs4p+kiQ/0BNDEFwBEmRsXmnn
         AXUJagH1FPK05qzBOVxE4DunLiT9ilRG0a/nL6CamliXksE33L1ZtYRHeMC/RBNF9bjr
         ENNBpEVcB8hja9Q+HLg/ZLgQ2N8jJGH3DS3NfhTyOo/rs+2AAya4eTIJdkHD2W51hwOB
         MN3A==
X-Gm-Message-State: AB4q+uFw+tr+0T6aWdo0N6DlB4mGQhn4qchXN/9Qzw2edfqtW6LO1xjD
	Uesi2gUbLdGMftNr5ftyfUh8E6YBky386t7LQiTGxOIhy+8Q9oBASbEM/MCQjhLwkp2i6VGsVzA
	0N8UK2xiSGW8Ev+XTmTeoaTBbq0pZRVfT/g==
X-Gm-Gg: AZFdTZfeSeDNd5X4fnfOnaNT6O9YyV3Yr1pMSOZGSsTi+7lm/RqzlDTlC6SZiYvYiB5
	HVTcK2OqmiutSgxD7Eg/P/AoiDYm4FI+WlzqrVmhJmodw7yVtFs01yMR/XpxjQXD4Vo/TI8hC1V
	5MZ2zg7xe03JnFN0BEhW7e/STnB+SEau5D6fADd8DduBzxIbY/n36dJDBZx64CRE7Fr09Fla5tM
	Nh0a+i/xvuEiJiNSAJCHVXoCtDROD9/9WXTY9dOxFmc21C4uQ8VVwTKgILjN0i4sU6qSTv61zjX
	QzBa36oj1OwIYQZRgHZZF1Zt7hVJ5MwWC0rAtQV/YoHZo8cllDrZNoywO2nm6Ct/nHUsoFaBDhw
	tyi/3RogXZB6WsxxyiR80mlDgqwf6ZutlNx5hWne3o5cfy/dhav1uP5whw+lc0OFO5B7bv9fXaC
	OnqYz/DqCZb+RSHToXFXcyyge7V0UliiEIeipgAskdG0W+N01RTqhNi2D4u6uo3/p9I5Ly
X-Received: by 2002:a17:906:c102:b0:c31:8cfe:9a25 with SMTP id
 a640c23a62f3a-c56a35a26eemr500007166b.9.1797633049412; Fri, 18 Dec 2026
 14:30:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 14:30:47 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tokenjunkielabs@gmail.com
Date: Fri, 18 Dec 2026 14:30:47 -0800
X-Gm-Features: Aa3M54pWPT3h34cUcZsOTtYkMiBUtc6mh3_6rq3ICK_go4b1TmEr_Om76z18KRU
Message-ID: <CAJdSjCwDoSRVo0zFYCURt6yABmnOgcGeTV1zd248-iGO8zzXdw@mail.gmail.com>
Subject: [PATCH v2] dt: dt-extract-compatibles: prune all hidden directories
To: robh@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bryce Muhlnickel <tokenjunkielabs@gmail.com>

The extractor removes hidden directories from the os.walk() directory
list while iterating over it. When two hidden directories are adjacent,
removing the first skips the second. The extractor can then report stale
compatible strings from the skipped directory.

Filter the list in place so os.walk() prunes all hidden directories.
Explicit file arguments and the existing symlink behavior are unchanged.

Tested with CPython 3.12.16 and the in-tree leds-gpio.c from f9a8dc781b30.
Two recursive CLI cases failed on stock; all five checks passed with the
patch. The controls cover visible recursion, explicit file input, and
directory symlinks. Python compilation and git apply --check also passed.

Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow
symlinks when walking tree")
Signed-off-by: Bryce Muhlnickel <tokenjunkielabs@gmail.com>
---
Changes in v2:
- Correct author identity and add sign-off.
- Resubmit as a clean inline patch. No code changes.

 scripts/dtc/dt-extract-compatibles | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/scripts/dtc/dt-extract-compatibles
b/scripts/dtc/dt-extract-compatibles
index 87999d7..abc3fb4 100755
--- a/scripts/dtc/dt-extract-compatibles
+++ b/scripts/dtc/dt-extract-compatibles
@@ -98,9 +98,7 @@ def print_compat(filename, compatibles):
 def glob_without_symlinks(root, glob):
 	for path, dirs, files in os.walk(root):
 		# Ignore hidden directories
-		for d in dirs:
-			if fnmatch.fnmatch(d, ".*"):
-				dirs.remove(d)
+		dirs[:] = [d for d in dirs if not d.startswith(".")]
 		for f in files:
 			if fnmatch.fnmatch(f, glob):
 				yield os.path.join(path, f)
