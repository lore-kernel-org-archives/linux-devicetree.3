Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277235;
	b=DzfipvaNXcFln6kmOjZnJJQYhVnI4A21pxOeiAzUL2IKXboe2ff++NomyVNLzbesQcKu
	 pHN4I+OdlsS2Jb5yynX+GlL6BEgLpfavFisXNYjdsfWY1jtrVyBVCqERX8Zwym8LGn5Qi
	 +DmpTuwI6GJ2ipwHzReoU6W9ZjGXPgEiCfeXqq2m+mBpgyQcMw+wlswAcDugmo1Qy5A0Z
	 /5hPQlELAKfPWhmcS/tE3bktT5aKUaI1jP4jpP90ikSf8ym+UsvzEmxmNU6W16WH+uXlJ
	 AxqOoYlO+LE0F60ZK7EH1bg+ft6RIx/ryT591PWWz5LHew79wkmq8MOOwyQR1crep4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2WbASXQWhzjRvH0HvAVUHcoreZH9EnRUJjhR7KMWXn8=;
	b=i2YD2JtRFyla0ghmRGYF0aPLANJAlDF/aFfMGuFhdZaJo7ln15rvtfMKLy6l2AGmUk72
	 Hb4OWyncLtb3rqDsuLw/BWSP6SxpqwL4Y0sBKyWdEvqyjAm+qfcwPEpjiPDVEQ0DbrO4q
	 QxToQy0zLTy3GTWKo+1mRxnPQ3/3Z5VGfLtHFeUetA/8LpVyBP4KR1+ooHP2uco6AVeMZ
	 rLVrCYub5Hmed1ExVtNXSMgsPJ5yWUY7QHkPoTO1XSs0zpD860VpHtNbFTUg99GzLoCHl
	 p2/IKBcPSTUuZ7CdTUtUIkiBSgqbmwyL5B4nLrmoMT38WsYeHRh10uBuowQohxraTdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WAjWLGn6;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D89606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D89606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WAjWLGn6
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so8075558eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797277233; x=1797882033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WbASXQWhzjRvH0HvAVUHcoreZH9EnRUJjhR7KMWXn8=;
        b=WAjWLGn6lrK9uKVAxugTay16r7z+EP+RQ+i7PviX1zugk4QJvsejg7mRQiJ+HQF+xa
         PcPbseuUNxmDrWd40MRCr3FlAIsia+4GNBVAqmvWD1OzmqTl3iDYWktV1+WLBCD2VFq8
         ZZFQZetsynpWfxnB/7lwZVtrrMIyPaI74w5Rw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277233; x=1797882033;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2WbASXQWhzjRvH0HvAVUHcoreZH9EnRUJjhR7KMWXn8=;
        b=MXAQzIsU3ms4GkYpmF/sSf5ssXVN0EjX+F9NHMHiFCrqmM+1cNVrAS/CcXz7p9R/6b
         V6ySSUcP6uA2w9ipBvENOywYR4lX99mDeFVa1u2oxSQFrcII/Ig+K/TCFD7Jvukz1nRo
         hRznv71sVHtYOGbM4rTP7af3iOG0Xx1AFzOOg321KZaetwzABhh3tfwi0ukGjlPnwPqK
         oagM+LjTg15yGCisdjIYC96/03aAGjk1+MWZQTTjpvWbp/yI566mzRrSFSTyfiO1mnFd
         BHjptEo3SuCarV/129ipSgpE4QFjVb1z0oNXv+k0k1g5kh4EV00SR+tk1z88BkXnAuP8
         Cm7w==
X-Forwarded-Encrypted: i=1; AL+hErGrJ5MtSDJ/TJLp9GXWxoiXbea/Yufx6mPNI5ngg9xBCMeMfnzv4vFitOXu05G0OhYEyiB/mcGvcfOK@vger.kernel.org
X-Gm-Message-State: APuU4Z+G7ae/U5RqoF3yQtvZMc8GmRrd1hn8NKTKrHBTk+46UEtnUHfp
	dFJlYcIz8mQeZvDs/bNsJrAs6oK+Fp1EQDDDcEhd3DPhXax2MUYwyubPPJ1f00Q0aQ==
X-Gm-Gg: AZFdTZeiohefJU3MEwwr4jVb6OEJnV2x53DGO3zwbWZIR5YgrJ6CvqODxZ1g0SeTmny
	ziUsd0ML32fZbqy9r7yXkBuBGX+C2XdvtHMO1dKm1OJaV6AalDE5q6dgQOt9toR+M/1ti14Mac+
	tayxocyCLEaWCnzOAzMFjMme7iP75UPzwYWO+dUOS18l9yKse45WryvJjAlaNqkh5VLhtDfLjlF
	wYQfWNWcBEzILOmSxOpGfDsWieOMWUu53hMnltnAMNPsn15frx8Ds3vi3tJLV2QdpdkQQHrPj3s
	pF0LY3ba+kdmv9BgWDQDXAhTk4XyLcCUgqZvzcJGP2DbRhp6BIbL1SvGhjKjA3+ymVL97QbVSKF
	/p58ub1w9zB0c3qoEilpFK6+vcnzLdlbbv4u4GTOzHwrdpgOO5GlAcllLU5STamw3/73XSW1Yq9
	Slllds3+D2y3tmOE1jPUG8cUkCh5emHcWBbGrDhBjwdqruI93JGEABTIDspQ8GVc5lgtNNrt19C
	6GKUW8fzaHvfbMRC5/XrjlFG2ZHgMMc20sNmSlme36k2JpDjuD6v4y+o3x9EeuTpadDEuX9QN2Z
	+TrTJ6DL/41tlq6FNwlIzeW7tb4E0Ms1uwrzkZKwLJP+pVqFzJ24spua8PRxQ19yAJkEhNodW8h
	9ZsSzEQau8QV+26AEs0DOZIAV1I5/FhpNdFlikrJr3+h//sfNDkO2fW0=
X-Received: by 2002:a05:7300:7496:b0:376:6530:248f with SMTP id 5a478bee46e88-389fc952fe0mr9469640eec.24.1797277233199;
        Mon, 14 Dec 2026 11:40:33 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1f6:a1f6:67ea:f7c0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm27395024eec.23.2026.12.14.11.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:40:32 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: =?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Lucas Wei <lucaswei@google.com>,
	Joonwon Kang <joonwonkang@google.com>,
	Subhash Jadavani <sjadavani@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v5 0/2] mailbox: Introduce the goog-mba driver
Date: Mon, 14 Dec 2026 11:39:02 -0800
Message-ID: <20261214193959.1899277-1-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The goal of this series is to land support for the goog-mba (MailBox
Array) IP block that's present in Pixel 10 phones.

As can be seen in the device-tree bindings for the goog-mba IP block,
the mailbox IP block in Pixel 10 phones is fairly sophisticated.
Notably:
* It has hardware features that support queuing, meaning that more
  than one mailbox message can be pending at a time.
* The "channels" in a given mailbox array aren't homogeneous. Each
  "channel" in the mailbox array can have a different amount of memory
  for messages. Really, the "channels" in a mailbox are considered to
  be full single-channel mailboxes and a grouping of mailboxes is
  considered a "mailbox array" (hence the IP block being named "mba").

The two mailbox core prerequisite patches from v4 (allowing
`#mbox-cells = <0>` without a custom xlate and matching mailboxes by
`fwnode`) have already been applied to `mailbox/for-next` (commits
4dd747770720 and 7ba22da0ac38), so this v5 series is rebased onto
`mailbox/for-next` and contains only the DT binding and `goog-mba`
driver patches. For TX queue mode, as suggested in v1 review,
`goog-mba` exposes each hardware queue slot as a virtual mailbox
channel rather than adding queueing support to the mailbox core.

This is a fairly big rewrite from the downstream MBA driver shipping
on Pixel 10 phones, which jumped through some awkward hoops because of
the way it got queuing to work. It has been tested on a Pixel 10 Pro
XL (Mustang) both upstream with work-in-progress Laguna CPM, pinctrl,
PCIe, and RTC drivers (TX/RX queue modes) and ported into our
downstream 6.18 Android kernel against CPM, GDMC (simple mode 4-word
half-duplex TX/RX and oneway), and AOC (simple mode doorbells and
1-word TX).

Links to previous versions:
v1: https://lore.kernel.org/r/20260714222338.2965707-1-dianders@chromium.org/
v2: https://lore.kernel.org/r/20261023235408.3063350-1-dianders@chromium.org/
v3: https://lore.kernel.org/r/20261207221902.1761867-1-dianders@chromium.org/
v4: https://lore.kernel.org/r/20261211025619.3129204-1-dianders@chromium.org/

Changes in v5:
- Add convention-to-property mapping table to description (Tudor).
- Add maximum: 0x1000 constraint on child reg size (Tudor).
- Remove blank lines between properties in the example (Tudor).
- Collect Tudor's Reviewed-by tag.
- Drop "mailbox: Allow #mbox-cells = <0> without specifying a custom
  xlate" and "mailbox: Find a matching mailbox by fwnode rather than
  device", which were applied to mailbox/for-next (Jassi).
- Rebase onto mailbox/for-next (44e07978690b).
- Return -EOPNOTSUPP instead of -EINVAL from goog_mba_rxq_send_data()
  (Tudor).
- Preserve MSG_INT in goog_mba_mbox_init(), clearing only ACK_INT so
  pre-probe RX messages are not lost (Sashiko, Tudor).
- Document mailbox core behavior for refused messages in
  goog-mba-message.h (Tudor).
- Collect Tudor's Reviewed-by tag.

Changes in v4:
- Drop redundant "bindings" and stale "goog-mba" from subject (Sashiko).
- Order reg before ranges in required (Sashiko).
- Clarify that global registers are read-only for clients (Tudor).
- Drop client-inaccessible host region from parent reg, keeping only
  the global registers (Tudor).
- Constrain ranges to maxItems: 1 (Tudor).
- Enforce 0x1000-byte alignment on child mailbox node names and reg
  offsets (Tudor).
- Drop redundant default value wording from google,rx-payload-words
  description (Tudor).
- Replace google,mba-queue-mode and google,tx-payload-words with
  mutually exclusive google,tx-queue-payload-words,
  google,rx-queue-payload-words, and google,rx-payload-words (Tudor).
- Use generic mailbox@ parent node name in the example and note that
  the parent is not itself a mailbox provider (Tudor).
- Add comments describing the non-queued example sub-nodes (Tudor).
- Update copyright year to 2025-2026.
- Drop redundant third paragraph from commit message (Tudor).
- Drop #include <linux/mod_devicetable.h> (Uwe).
- Rename Kconfig option from GOOG_MBA_MBOX to GOOGLE_MBA (Tudor).
- Update copyright headers to 2025-2026 without "(c)" (Tudor).
- Remove goog-mba-priv.h and move private structs into goog-mba.c with
  top-of-struct kernel-doc blocks grouped by lock/ownership (Tudor).
- Unify tracepoints into three plain-value events (goog_mba_send_data,
  goog_mba_rx, goog_mba_txdone) recording channel index, init flag, and
  completed TX FIFO channels, and switch to TRACE_INCLUDE_PATH . with
  CFLAGS_goog-mba.o := -I$(src) (Tudor).
- Prefix register/constant macros with GOOG_MBA_, drop _OFFSET, and
  rename CLIENT_IRQ_MASK_* to GOOG_MBA_CLIENT_IRQ_EN_* (Tudor).
- Split ops, ISRs, and setup hooks per operating mode (simple, RX queue,
  TX queue) via a mode descriptor table, and split goog_mba_mbox_init()
  into parsing and setup phases (Tudor).
- In goog_mba_simple_isr(), copy unread RX payloads out of shared memory
  and ack MSG_INT before calling mbox_chan_txdone(), while still
  delivering tx_done() before rx_callback() for half-duplex clients.
- Match v4 bindings: map global reg at index 0, use
  of_property_read_reg() for child offsets, and parse the mutually
  exclusive google,tx-queue-payload-words,
  google,rx-queue-payload-words, and google,rx-payload-words properties
  (Tudor).
- Use __ioread32_copy() and __iowrite32_copy() for payloads (Tudor).
- Switch send_data() validation errors to dev_err_ratelimited() and use
  dev_WARN_ONCE() for init ordering violations (Tudor).
- Use a per-mailbox name for /proc/interrupts and tracepoints, use
  %pfwP with mbox.fwnode in runtime logs, and drop goog_mbox->np and
  of_node_put_void() (Tudor).
- Drop redundant dev_err_probe() around devm_request_irq() and
  devm_platform_get_and_ioremap_resource() (Tudor).
- Add mode usage overview, lifetime/context notes, in-order TX
  completion notes, and init-violation behavior to goog-mba-message.h
  and TX ISR comments (Tudor).
- Convert goog-mba-message.h struct member docs from inline to
  top-of-struct kernel-doc blocks for consistency.
- Read back CLIENT_OUTSTANDING_MSG before releasing goog_mbox->lock in
  goog_mba_txq_send_data() to order posted doorbell writes against a
  concurrent TX ISR on another CPU.
- Format register window size mismatch in hex and keep TRACE_EVENT()
  names on the opening line.

Changes in v3:
- Use core.yaml# instead of base.yaml# for $schema (Sashiko).
- Use 4-space indentation in the example DTS (Sashiko).
- Require both Host and Global reg entries for google,lga-mailbox-array
  and drop "(if they exist)" / "(not present on newer IP blocks)"
  wording (Krzysztof).
- Document the 0x1000-byte stride between mailbox sub-nodes and how
  each offset maps to its index in the global registers (Jassi).
- Expand the example to show a mailbox array with sparse slots and
  mixed queued, non-queued, and doorbell-only mailboxes (Krzysztof).
- Enforce that google,mba-queue-mode requires exactly one of non-zero
  google,rx-payload-words or google,tx-payload-words, and set minimum: 1
  for google,tx-payload-words.
- Move the binding's MAINTAINERS entry into this patch.
- Fix typos in queued RX/TX descriptions ("fixed-size" and
  "fixed-sized payload" -> "fixed-size payload").
- Add ARCH_GOOGLE || COMPILE_TEST, OF, and HAS_IOMEM dependencies in
  Kconfig (Jassi).
- Change payload_words from u8 to u16 in goog_mba_{tx,rx}_msg so 256
  words does not truncate to 0 (Jassi), and cap hardware-reported
  buffer size at 256 words.
- Add top-level kernel-doc headers for structs in goog-mba-message.h
  (Jassi) and goog-mba-priv.h, and fix stale/minor member and section
  comments in goog-mba-priv.h.
- Fix TRACE_INCLUDE_PATH to ../../drivers/mailbox and trace RX before
  advancing rx_idx (Jassi).
- Guard memcpy() in payload tracepoints so zero-payload transfers do
  not call memcpy(..., NULL, 0).
- Remove unused headers/macros, add direct includes, drop double blank
  line, use unsigned loop counters, and rename platform_driver to
  goog_mba_driver (Jassi).
- Use BIT() for SET_HOST_IRQ and CLIENT_IRQ_STATUS_* definitions and
  devm_mutex_init() for startup_lock.
- Validate payload pointer when payload_words > 0 (Jassi).
- Reject init flag outside queue mode and check RX-only queued TX
  before payload size in goog_mba_send_data().
- Write TX queue init messages at index 0 (resetting tx_idx before
  writing rather than only afterward) and reject overlapping init or
  regular TX sends while an init or prior TX message is in flight.
- Add a reset_queue output flag to struct goog_mba_rx_msg so queue-mode
  clients can reset rx_idx to 0 on a remote reset message.
- Only enable ACK_INT (and ENABLE_HOST_AUTO_ACK) on TX-only queued
  mailboxes and MSG_INT on RX-only queued mailboxes (Jassi).
- Mask CLIENT_IRQ_STATUS reads to enabled direction bits and bound the
  queued RX drain loop to one hardware queue per IRQ in goog_mba_isr().
- Use spinlock_irqsave in goog_mba_handle_tx_interrupt() (safe under
  threadirqs), pop completed tx_fifo entries into a staging array under
  the same lock acquisition that updates outstanding_msgs, and keep
  software outstanding_msgs unchanged if hardware reports a larger
  count.
- Track active channels in a bitmap to reject late sends during
  shutdown, clear freed channels from tx_fifo, synchronize_irq() if
  other channels remain active, and clear CLIENT_IRQ_CONFIG then poll
  CLIENT_OUTSTANDING_MSG == 0 when the last channel shuts down.
- On startup (0 -> 1 active channels), fail with -EBUSY if hardware
  still reports outstanding TX messages, reset tx_fifo/tx_idx/rx_idx
  locklessly while the IRQ is disabled, clear stale ACK_INT without
  touching MSG_INT, and write CLIENT_IRQ_CONFIG.
- Derive global register index from the untranslated child reg offset
  divided by CLIENT_REG_STRIDE instead of masking the physical address
  with magic constants (Jassi), fixing non-128 KiB aligned MBA
  instances and checking #address-cells, alignment, child register
  window size, and global region bounds.
- Drop optional-global CLIENT_NUM_MSG_REG fallback to match the updated
  DT binding (Krzysztof) and map the global resource once (Jassi).
- Move IRQ setup/request after buffer/lock initialization and right
  before registering the mailbox controller (Jassi).
- Move the DT binding's MAINTAINERS entry into the bindings patch.

Changes in v2:
- Rename binding file to google,lga-mailbox-array.yaml.
- Drop generic "google,mailbox-array" fallback compatible.
- Add "google,tx-payload-words" property for queue-mode TX message size.
- Remove unused labels in DT example.
- Drop "dt-bindings: mailbox: Don't require #mbox-cells to be 1"
  (handled by deleting old mailbox.txt and updating dt-schema).
- Drop "mailbox: Simplify circular queue math with mod arithmetic" and
  "mailbox: Add support for mailbox controllers that can queue".
- Expose a mailbox channel per TX queue slot instead of adding
  `has_queue` to the mailbox core.
- For queue mode, read `google,tx-payload-words` from DT instead of
  detecting TX payload size on the first transfer.
- Match "google,lga-mailbox-array" instead of "google,mailbox-array".
- Move MAINTAINERS entries under GOOGLE TENSOR SoC SUPPORT.
- Use guard(spinlock_irqsave) and scoped_guard(spinlock).

Douglas Anderson (2):
  dt-bindings: mailbox: Add Google Laguna MailBox Array
  mailbox: goog-mba: Introduce the goog-mba mailbox driver

 .../mailbox/google,lga-mailbox-array.yaml     |  271 ++++
 MAINTAINERS                                   |    3 +
 drivers/mailbox/Kconfig                       |   11 +
 drivers/mailbox/Makefile                      |    3 +
 drivers/mailbox/goog-mba-trace.h              |  115 ++
 drivers/mailbox/goog-mba.c                    | 1193 +++++++++++++++++
 include/linux/mailbox/goog-mba-message.h      |  104 ++
 7 files changed, 1700 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 include/linux/mailbox/goog-mba-message.h

-- 
2.56.1.987.g2ec0ab4260-goog

